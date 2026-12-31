-- FPGAeduDesign · Kallpax Core-20k
-- 12 · OLED: texto en la pantalla de la placa, 128 x 64 (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity oled_texto is
    generic (
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        oled_scl, oled_sda : inout std_logic
    );
end entity;

architecture estructural of oled_texto is
    signal x   : unsigned(6 downto 0);
    signal pag : unsigned(2 downto 0);
    signal px  : std_logic_vector(7 downto 0);
begin
    u_pantalla : entity work.pantalla
        port map (clk => clk, x => x, pag => pag, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
end architecture;
