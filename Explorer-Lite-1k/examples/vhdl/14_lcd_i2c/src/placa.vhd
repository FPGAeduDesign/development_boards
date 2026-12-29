-- FPGAeduDesign · Explorer Lite-1k V1.0
-- Datos de la placa y del módulo conectado

package placa is
    constant CLK_HZ  : positive := 27_000_000;  -- reloj de la Explorer Lite-1k
    constant LCD_DIR : natural  := 16#27#;      -- 16#27# (PCF8574) o 16#3F# (PCF8574A)
end package;
