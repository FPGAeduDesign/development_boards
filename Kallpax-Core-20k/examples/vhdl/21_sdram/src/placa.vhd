-- FPGAeduDesign · Kallpax Core-20k
-- 21 · Datos de la placa y de la memoria
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package placa is
    constant CLK_HZ : positive := 50_000_000;          -- 100 MHz de la placa entre 2
    -- SDRAM interna: 4 bancos x 2048 filas x 256 columnas x 32 bits = 8 MB
    constant BITS_DIR : positive := 21;                -- banco (2) & fila (11) & columna (8)
end package;
