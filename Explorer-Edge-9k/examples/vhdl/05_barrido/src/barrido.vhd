-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 05 · Barrido de 8 LEDs (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity barrido is
    generic (CICLOS_PASO : positive := CLK_HZ / 1000 * 90);  -- 90 ms
    port (
        clk : in  std_logic;
        led : out std_logic_vector(7 downto 0)      -- LD1..LD8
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
