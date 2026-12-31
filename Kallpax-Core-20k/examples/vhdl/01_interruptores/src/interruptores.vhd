-- FPGAeduDesign · Kallpax Core-20k
-- 01 · Interruptores → LEDs: cada interruptor enciende su LED
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity interruptores is
    port (
        sw  : in  std_logic_vector(7 downto 0);  -- SW1..SW8 (ON = '1')
        led : out std_logic_vector(7 downto 0)   -- LD1..LD8
    );
end entity;

architecture estructural of interruptores is
begin
    led <= sw;
end architecture;
