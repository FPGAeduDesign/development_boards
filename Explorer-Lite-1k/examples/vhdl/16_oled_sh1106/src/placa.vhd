-- FPGAeduDesign · Explorer Lite-1k V1.0
-- Datos de la placa: es lo único que cambia del código al usar otra

package placa is
    constant CLK_HZ : positive := 27_000_000;  -- reloj de la Explorer Lite-1k
    constant OLED_GIRADA : boolean := true;    -- gira la imagen 180° según cómo quede montada la OLED
end package;
