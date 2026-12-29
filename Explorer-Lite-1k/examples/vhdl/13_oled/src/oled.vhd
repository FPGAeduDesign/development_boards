-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 12 · OLED SSD1306: la prepara una vez y después la redibuja sin parar
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity oled is
    generic (CUARTO : positive; CICLOS_ARRANQUE : positive; FILAS : positive := 64);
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
    -- 0x78: dirección; 0x00: siguen comandos
    constant PAGINAS  : positive := FILAS / 8;

    function byte (valor : natural) return std_logic_vector is
    begin
        return std_logic_vector(to_unsigned(valor, 8));
    end function;

    function patillas return std_logic_vector is       -- cómo está cableado el panel
    begin
        if FILAS = 32 then return x"02"; end if;
        return x"12";
    end function;

    constant PREPARAR : lista_t(0 to 25) := (
        x"78", x"00", x"AE", x"D5", x"80", x"A8", byte(FILAS - 1), x"D3", x"00", x"40", x"8D", x"14", x"20",
        x"00", x"A1", x"C8", x"DA", patillas, x"81", x"CF", x"D9", x"F1", x"DB", x"40", x"A6", x"AF");
    constant ORIGEN   : lista_t(0 to 7) := (x"78", x"00", x"21", x"00", x"7F", x"22", x"00", byte(PAGINAS - 1));

    type estados is (ARRANQUE, INICIO, ENVIAR, PARADA);
    type bloques is (B_PREPARAR, B_ORIGEN, B_DIBUJO);
    signal estado       : estados := ARRANQUE;
    signal bloque       : bloques := B_PREPARAR;
    signal espera       : natural range 0 to CICLOS_ARRANQUE - 1 := 0;
    signal n            : natural range 0 to 1025 := 0;          -- byte dentro del bloque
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
            when B_ORIGEN =>
                if n <= ORIGEN'high then dato <= ORIGEN(n); else dato <= x"00"; end if;
                fin <= n = ORIGEN'high;
            when B_DIBUJO =>                                      -- 0x40: siguen 1024 datos
                if n = 0 then dato <= x"78"; elsif n = 1 then dato <= x"40"; else dato <= px; end if;
                fin <= n = 128 * PAGINAS + 1;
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
                        pixel  <= (others => '0');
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
                        if bloque = B_ORIGEN then
                            bloque <= B_DIBUJO;
                        else
                            bloque <= B_ORIGEN;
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
