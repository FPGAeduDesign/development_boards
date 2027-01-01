-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 23 · Tres cuadros en la PSRAM: uno se escribe, otro se muestra y el tercero espera
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cuadros is
    generic (RELOJ_HZ : positive; ANCHO : positive := 320; ALTO : positive := 240);  -- ANCHO múltiplo de 32
    port (
        clk : in std_logic;                                -- reloj de la PSRAM
        -- cámara
        pclk, vsync, href : in std_logic;
        d                 : in std_logic_vector(7 downto 0);
        gris              : in std_logic;              -- '1' muestra en blanco y negro
        -- pantalla: cada píxel guardado se muestra en 2x2
        reloj_p : in  std_logic;
        x       : in  natural range 0 to 799;
        y       : in  natural range 0 to 524;
        color   : out std_logic_vector(15 downto 0);       -- RGB565, un ciclo después de x, y
        -- pines internos de la PSRAM
        O_psram_ck      : out   std_logic_vector(1 downto 0);
        O_psram_ck_n    : out   std_logic_vector(1 downto 0);
        O_psram_cs_n    : out   std_logic_vector(1 downto 0);
        O_psram_reset_n : out   std_logic_vector(1 downto 0);
        IO_psram_dq     : inout std_logic_vector(15 downto 0);
        IO_psram_rwds   : inout std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of cuadros is
    constant PALABRAS : positive := ANCHO / 2;             -- de 32 bits, por línea
    subtype cuadro_t is natural range 0 to 2;

    -- cámara
    signal c_escribir, c_aviso : std_logic;
    signal c_dir               : unsigned(8 downto 0);
    signal c_dato              : std_logic_vector(31 downto 0);
    signal c_numero            : unsigned(7 downto 0);
    -- pantalla
    signal pide                : std_logic := '0';
    signal pide_linea          : unsigned(7 downto 0) := (others => '0');
    signal p_dir               : unsigned(8 downto 0);
    signal p_dato              : std_logic_vector(31 downto 0);
    signal mitad               : std_logic := '0';
    -- árbitro
    type estados is (LIBRE, PREPARA, ORDENA, ESPERA);
    signal estado              : estados := LIBRE;
    signal c_sinc, p_sinc      : std_logic_vector(2 downto 0) := "000";
    signal w_quedan, r_quedan  : std_logic := '0';
    signal w_pos, r_pos        : natural range 0 to 255 := 0;      -- primera palabra de la ráfaga
    signal w_linea, r_linea    : unsigned(7 downto 0) := (others => '0');
    signal escribiendo         : cuadro_t := 0;
    signal listo_c             : cuadro_t := 1;                    -- el último completo
    signal mostrando           : cuadro_t := 2;
    signal es_escritura        : std_logic := '0';
    signal w_i, r_i            : unsigned(7 downto 0) := (others => '0');
    signal w_dir, w_sig        : unsigned(8 downto 0);
    signal w_dato              : std_logic_vector(31 downto 0);
    signal r_dir               : unsigned(8 downto 0);
    -- PSRAM
    signal pedir, siguiente, valido, listo : std_logic;
    signal dir                 : unsigned(20 downto 0);
    signal leido               : std_logic_vector(31 downto 0);
begin
    u_captura : entity work.captura
        generic map (ANCHO => ANCHO, ALTO => ALTO)
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d, gris => gris,
                  escribir => c_escribir, direccion => c_dir, dato => c_dato, aviso => c_aviso, numero => c_numero);

    u_entrada : entity work.linea
        port map (reloj_e => clk, escribir => c_escribir, dir_e => c_dir, entra => c_dato,
                  reloj_l => clk, dir_l => w_sig, sale => w_dato);

    u_salida : entity work.linea
        port map (reloj_e => clk, escribir => valido, dir_e => r_dir, entra => leido,
                  reloj_l => reloj_p, dir_l => p_dir, sale => p_dato);

    -- Pantalla: al empezar cada línea par se pide la línea siguiente de la imagen
    p_dir <= to_unsigned((y / 2) mod 2, 1) & to_unsigned((x / 4) mod 256, 8);
    color <= p_dato(31 downto 16) when mitad = '1' else p_dato(15 downto 0);

    process (reloj_p)
    begin
        if rising_edge(reloj_p) then
            if (x / 2) mod 2 = 1 then mitad <= '1'; else mitad <= '0'; end if;
            if x = 0 and y < 2 * ALTO and y mod 2 = 0 then
                pide <= not pide;
                if y = 2 * ALTO - 2 then
                    pide_linea <= (others => '0');
                else
                    pide_linea <= to_unsigned(y / 2 + 1, 8);
                end if;
            end if;
        end if;
    end process;

    -- Árbitro: reparte la PSRAM ráfaga a ráfaga; la pantalla tiene prioridad
    w_sig <= w_dir + 1 when siguiente = '1' else w_dir;
    pedir <= '1' when estado = ORDENA else '0';
    r_dir <= r_linea(0) & r_i;

    process (clk)
    begin
        if rising_edge(clk) then
            c_sinc <= c_sinc(1 downto 0) & c_aviso;
            p_sinc <= p_sinc(1 downto 0) & pide;
            w_dir  <= w_sig;
            if valido = '1' then
                r_i <= r_i + 1;
            end if;

            case estado is
                when LIBRE =>
                    if listo = '1' then
                        if r_quedan = '1' then
                            es_escritura <= '0';
                            r_i <= to_unsigned(r_pos, 8);
                            dir <= to_unsigned(mostrando, 5) & r_linea & to_unsigned(r_pos, 8);
                            estado <= PREPARA;
                        elsif w_quedan = '1' then
                            es_escritura <= '1';
                            w_dir <= w_linea(0) & to_unsigned(w_pos, 8);
                            dir <= to_unsigned(escribiendo, 5) & w_linea & to_unsigned(w_pos, 8);
                            estado <= PREPARA;
                        end if;
                    end if;
                when PREPARA =>                            -- la memoria de línea tarda un ciclo
                    estado <= ORDENA;
                when ORDENA =>
                    estado <= ESPERA;
                when ESPERA =>
                    if listo = '1' then
                        estado <= LIBRE;
                        if es_escritura = '0' then
                            if r_pos + 16 >= PALABRAS then r_quedan <= '0'; else r_pos <= r_pos + 16; end if;
                        elsif w_pos + 16 >= PALABRAS then
                            w_quedan <= '0';
                            if w_linea = ALTO - 1 then     -- cuadro completo: pasa al que está libre
                                listo_c <= escribiendo;
                                if escribiendo /= mostrando and listo_c /= mostrando then
                                    escribiendo <= listo_c;        -- el completo anterior ya no sirve
                                else
                                    escribiendo <= 3 - escribiendo - mostrando;
                                end if;
                            end if;
                        else
                            w_pos <= w_pos + 16;
                        end if;
                    end if;
            end case;

            if c_sinc(2) /= c_sinc(1) then                 -- llegó una línea de la cámara
                w_linea  <= c_numero;
                w_pos    <= 0;
                w_quedan <= '1';
            end if;
            if p_sinc(2) /= p_sinc(1) then                 -- la pantalla pide una línea
                r_linea  <= pide_linea;
                r_pos    <= 0;
                r_quedan <= '1';
                if pide_linea = 0 then                     -- cuadro nuevo en pantalla: el último completo
                    mostrando <= listo_c;
                end if;
            end if;
        end if;
    end process;

    u_psram : entity work.psram
        generic map (CLK_HZ => RELOJ_HZ)
        port map (clk => clk, pedir => pedir, escribir => es_escritura, dir => dir, largo => 15,
                  dato_e => w_dato, siguiente => siguiente, dato_s => leido, valido => valido, listo => listo,
                  O_psram_ck => O_psram_ck, O_psram_ck_n => O_psram_ck_n, O_psram_cs_n => O_psram_cs_n,
                  O_psram_reset_n => O_psram_reset_n, IO_psram_dq => IO_psram_dq, IO_psram_rwds => IO_psram_rwds);
end architecture;
