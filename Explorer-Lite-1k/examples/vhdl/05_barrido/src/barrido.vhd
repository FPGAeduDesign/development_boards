-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 05 · Barrido de 4 LEDs (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity barrido is
    generic (CICLOS_PASO : positive := CLK_HZ / 1000 * 180);  -- 180 ms
    port (
        clk : in  std_logic;
        led : out std_logic_vector(3 downto 0)      -- LED4..LED7
    );
end entity;

architecture estructural of barrido is
    signal paso : std_logic;
begin
    u_divisor : entity work.divisor
        generic map (CICLOS => CICLOS_PASO)
        port map (clk => clk, pulso => paso);

    u_llenado : entity work.llenado
        port map (clk => clk, paso => paso, leds => led);
end architecture;
