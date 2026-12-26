-- FPGAeduDesign · Explorer Edge-9k V1.0
-- Datos de la placa: es lo único que cambia del código al usar otra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

package placa is
    constant CLK_HZ : positive := 27_000_000;  -- reloj de la Explorer Edge-9k
    constant OLED_FILAS : positive := 32;      -- 32 (pantalla de 0,91") o 64 (la de 0,96")
end package;
