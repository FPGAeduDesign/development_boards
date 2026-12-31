-- FPGAeduDesign · Kallpax Core-20k
-- 22 · Datos de la placa: es lo único que cambia del código al usar otra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package placa is
    constant CLK_HZ : positive := 100_000_000;
    constant LEIDOS : positive := 19;                  -- 3 de identificación + 8 de número único + 8 de datos
    constant RELLENO : positive := 4096;              -- cuántos FF iniciales se saltan como mucho
    subtype datos_t is std_logic_vector(8 * LEIDOS - 1 downto 0);  -- el primero leído queda arriba
end package;
