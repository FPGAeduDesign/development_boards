-- FPGAeduDesign · Kallpax Core-20k
-- Datos de la placa: es lo único que cambia del código al usar otra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.numeric_std.all;

package placa is
    type lecturas_t is array (0 to 7) of unsigned(15 downto 0);  -- una lectura por canal
    constant CLK_HZ : positive := 100_000_000;  -- reloj de la Kallpax Core-20k
end package;
