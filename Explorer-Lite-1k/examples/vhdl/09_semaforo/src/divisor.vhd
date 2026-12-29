-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 09 · Divisor: un pulso de habilitación cada CICLOS ciclos de reloj
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity divisor is
    generic (CICLOS : positive);
    port (
        clk   : in  std_logic;
        pulso : out std_logic
    );
end entity;

architecture rtl of divisor is
    signal cuenta : natural range 0 to CICLOS - 1 := 0;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if cuenta = CICLOS - 1 then
                cuenta <= 0;
                pulso  <= '1';
            else
                cuenta <= cuenta + 1;
                pulso  <= '0';
            end if;
        end if;
    end process;
end architecture;
