-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 02 · Compuertas lógicas: DIP 1 y 2 son las entradas, cada LED es una compuerta
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity compuertas is
    port (
        a, b : in  std_logic;                     -- DIP 1 y DIP 2
        led  : out std_logic_vector(7 downto 0)   -- LD1..LD8
    );
end entity;

architecture rtl of compuertas is
begin
    led(0) <= a and b;    -- LD1
    led(1) <= a or b;     -- LD2
    led(2) <= a xor b;    -- LD3
    led(3) <= a nand b;   -- LD4
    led(4) <= a nor b;    -- LD5
    led(5) <= a xnor b;   -- LD6
    led(6) <= not a;      -- LD7
    led(7) <= not b;      -- LD8
end architecture;
