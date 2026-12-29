-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 01 · Interruptores → LEDs: cada interruptor DIP enciende su LED
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity interruptores is
    port (
        sw  : in  std_logic_vector(3 downto 0);  -- DIP 1..4 (ON = '1')
        led : out std_logic_vector(3 downto 0)   -- LED4..LD4
    );
end entity;

architecture estructural of interruptores is
begin
    led <= sw;
end architecture;
