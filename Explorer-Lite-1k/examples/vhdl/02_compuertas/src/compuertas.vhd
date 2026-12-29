-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 02 · Compuertas lógicas: DIP 1 y 2 son las entradas, cada LED es una compuerta
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity compuertas is
    port (
        a, b : in  std_logic;                     -- DIP 1 y DIP 2
        led  : out std_logic_vector(3 downto 0)   -- LED4..LED7
    );
end entity;

architecture rtl of compuertas is
begin
    led(0) <= a and b;    -- LED4
    led(1) <= a or b;     -- LED5
    led(2) <= a xor b;    -- LED6
    led(3) <= a nand b;   -- LED7
end architecture;
