-- FPGAeduDesign · Kallpax Core-20k
-- 06 · Contador 0000-9999 en la OLED (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity contador is
    generic (
        CICLOS_CUENTA   : positive := CLK_HZ / 10;     -- 10 cuentas por segundo
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        rst                : in    std_logic;          -- S3
        sw                 : in    std_logic;          -- SW1: '0' sube, '1' baja
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0)  -- las dos últimas cifras, en BCD
    );
end entity;

architecture estructural of contador is
    signal rst_s, baja_s : std_logic_vector(1 downto 0) := "00";  -- sincronizan las entradas
    signal cuenta : unsigned(15 downto 0);
    signal hab    : std_logic_vector(0 to 4);
    signal x    : unsigned(6 downto 0);
    signal pag  : unsigned(2 downto 0);
    signal col  : natural range 0 to 7;
    signal car  : character;
    signal px   : std_logic_vector(7 downto 0);
begin
    process (clk)
    begin
        if rising_edge(clk) then
            rst_s  <= rst_s(0) & rst;
            baja_s <= baja_s(0) & sw;
        end if;
    end process;

    u_divisor : entity work.divisor generic map (CICLOS => CICLOS_CUENTA)
        port map (clk => clk, pulso => hab(0));

    cadena : for i in 0 to 3 generate
        u_digito : entity work.bcd
            port map (clk => clk, rst => rst_s(1), hab => hab(i), baja => baja_s(1),
                      valor => cuenta(4 * i + 3 downto 4 * i), acarreo => hab(i + 1));
    end generate;

    led <= std_logic_vector(cuenta(7 downto 0));

    u_textos : entity work.textos port map (clk => clk, x => x, pag => pag, cuenta => cuenta, baja => baja_s(1), car => car, col => col);
    u_oled : entity work.oled generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
    u_letras : entity work.letras port map (clk => clk, car => car, col => col, px => px);
end architecture;
