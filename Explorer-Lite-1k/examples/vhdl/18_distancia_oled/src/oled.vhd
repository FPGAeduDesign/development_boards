-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 18 · OLED SH1106 (1,3"): la prepara una vez y la redibuja franja por franja
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity oled is
    generic (CUARTO : positive; CICLOS_ARRANQUE : positive; GIRADA : boolean := false);
    port (
        clk   : in    std_logic;
        x     : out   unsigned(6 downto 0);            -- byte que se está pidiendo
        pag   : out   unsigned(2 downto 0);
        px    : in    std_logic_vector(7 downto 0);
        scl   : inout std_logic;
        sda   : inout std_logic
    );
end entity;

architecture rtl of oled is
    type lista_t is array (natural range <>) of std_logic_vector(7 downto 0);
    -- 0x78: dirección (0x3C); 0x00: siguen comandos
    -- El propio controlador gira la imagen: orden de columnas (A1/A0) y de filas (C8/C0)
    function elegir (normal, invertida : std_logic_vector(7 downto 0)) return std_logic_vector is
    begin
        if GIRADA then return invertida; end if;
        return normal;
    end function;

    constant PREPARAR : lista_t(0 to 22) := (
        x"78", x"00", x"AE", x"D5", x"80", x"A8", x"3F", x"D3", x"00", x"40", x"AD", x"8B",
        elegir(x"A1", x"A0"), elegir(x"C8", x"C0"), x"DA", x"12", x"81", x"CF", x"D9", x"22", x"A4", x"A6", x"AF");

    type estados is (ARRANQUE, INICIO, ENVIAR, PARADA);
    type bloques is (B_PREPARAR, B_FRANJA, B_DIBUJO);
    signal estado       : estados := ARRANQUE;
    signal bloque       : bloques := B_PREPARAR;
    signal espera       : natural range 0 to CICLOS_ARRANQUE - 1 := 0;
    signal n            : natural range 0 to 129 := 0;          -- byte dentro del bloque
    signal pixel        : unsigned(9 downto 0) := (others => '0');
    signal pedir, listo : std_logic;
    signal op           : std_logic_vector(1 downto 0);
    signal dato         : std_logic_vector(7 downto 0);
    signal fin          : boolean;
begin
    x     <= pixel(6 downto 0);
    pag   <= pixel(9 downto 7);
    pedir <= '0' when estado = ARRANQUE else '1';
    op    <= "00" when estado = INICIO else "11" when estado = PARADA else "01";

    process (bloque, n, px)
    begin
        case bloque is
            when B_PREPARAR =>
                if n <= PREPARAR'high then dato <= PREPARAR(n); else dato <= x"00"; end if;
                fin <= n = PREPARAR'high;
            when B_FRANJA =>                  -- qué franja y desde qué columna (la SH1106 empieza en la 2)
                case n is
                    when 0      => dato <= x"78";
                    when 1      => dato <= x"00";
                    when 2      => dato <= "10110" & std_logic_vector(pixel(9 downto 7));   -- 0xB0 + franja
                    when 3      => dato <= x"02";
                    when others => dato <= x"10";
                end case;
                fin <= n = 4;
            when B_DIBUJO =>                                      -- 0x40: siguen 128 datos
                if n = 0 then dato <= x"78"; elsif n = 1 then dato <= x"40"; else dato <= px; end if;
                fin <= n = 129;
        end case;
    end process;

    process (clk)
    begin
        if rising_edge(clk) then
            if estado = ARRANQUE then                             -- la pantalla tarda en encender
                if espera = CICLOS_ARRANQUE - 1 then
                    estado <= INICIO;
                else
                    espera <= espera + 1;
                end if;
            elsif listo = '1' then
                case estado is
                    when INICIO =>
                        estado <= ENVIAR;
                        n      <= 0;
                    when ENVIAR =>
                        if bloque = B_DIBUJO and n >= 2 then
                            pixel <= pixel + 1;
                        end if;
                        if fin then
                            estado <= PARADA;
                        else
                            n <= n + 1;
                        end if;
                    when PARADA =>
                        estado <= INICIO;
                        if bloque = B_FRANJA then
                            bloque <= B_DIBUJO;
                        else
                            bloque <= B_FRANJA;               -- 'pixel' ya apunta a la franja siguiente
                        end if;
                    when ARRANQUE => null;
                end case;
            end if;
        end if;
    end process;

    u_i2c : entity work.i2c
        generic map (CUARTO => CUARTO, FUERTE => false)
        port map (clk => clk, pedir => pedir, op => op, dato => dato, ack => '0',
                  listo => listo, leido => open, scl => scl, sda => sda);
end architecture;
