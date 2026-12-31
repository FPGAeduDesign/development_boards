-- FPGAeduDesign · Kallpax Core-20k
-- 27 · Datos de la placa
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package placa is
    constant CLK_HZ   : positive := 100_000_000;           -- reloj de la placa
    constant SDRAM_HZ : positive := 50_000_000;            -- reloj de la memoria
end package;
