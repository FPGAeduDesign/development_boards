-- FPGAeduDesign · Kallpax Core-20k
-- 03 · Binario, hexadecimal y decimal en la OLED: SW1 es el bit de peso 1 (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity binario_oled is
    generic (
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        sw                 : in    std_logic_vector(7 downto 0);  -- (0) = SW1
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0)   -- copia de los interruptores
    );
end entity;

architecture estructural of binario_oled is
    signal sinc1, sinc2 : std_logic_vector(7 downto 0) := x"00";
    signal bcd  : std_logic_vector(11 downto 0);
    signal x    : unsigned(6 downto 0);
    signal pag  : unsigned(2 downto 0);
    signal col  : natural range 0 to 7;
    signal car  : character;
    signal px   : std_logic_vector(7 downto 0);
begin
    process (clk)                                      -- sincroniza los interruptores
    begin
        if rising_edge(clk) then
            sinc1 <= sw;
            sinc2 <= sinc1;
        end if;
    end process;
    led <= sinc2;

    u_bcd : entity work.bin_bcd port map (clk => clk, bin => sinc2, bcd => bcd);
    u_textos : entity work.textos port map (clk => clk, x => x, pag => pag, sw => sinc2, bcd => bcd, car => car, col => col);
    u_oled : entity work.oled generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
    u_letras : entity work.letras port map (clk => clk, car => car, col => col, px => px);
end architecture;
