-- FPGAeduDesign · Kallpax Core-20k
-- 09 · Datos de la placa: es lo único que cambia del código al usar otra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

package placa is
    constant CLK_HZ : positive := 100_000_000;  -- reloj de la Kallpax Core-20k
end package;
