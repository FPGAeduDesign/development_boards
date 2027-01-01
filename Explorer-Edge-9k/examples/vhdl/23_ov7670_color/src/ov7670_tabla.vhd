-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 23 · Registros de la OV7670: 320x240 en YUV
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

-- Basados en sensors/ov7670.c de esp32-camera (proyecto OpenMV, Juan Schiavoni, licencia MIT)
-- Con 27 MHz de entrada y sin multiplicador (x"1140", x"6B0A"): con el x4 la cámara dejaba de responder
-- En YUV y no en RGB565: al reducir a 320x240 en RGB, la cámara mezcla mal el verde y salen motas
package ov7670_tabla is
    type tabla_t is array (natural range <>) of std_logic_vector(15 downto 0);   -- registro y valor
    constant TABLA : tabla_t := (
        x"1280", x"1200", x"1140", x"6B0A", x"8C00", x"0400", x"40C0", x"3A04",
        x"3DC0", x"0C04", x"3E19", x"703A", x"7135", x"7211", x"73F1", x"A202",      -- 320x240
        x"1428", x"1716", x"1804", x"3280", x"1903", x"1A7B", x"030A", x"0E61",
        x"0F4B", x"1602", x"1E37", x"2102", x"2291", x"2907", x"330B", x"350B",
        x"371D", x"3871", x"392A", x"3C78", x"4D40", x"4E20", x"6900", x"7410",
        x"8D4F", x"8E00", x"8F00", x"9000", x"9100", x"9600", x"9A00", x"B084",
        x"B10C", x"B20E", x"B382", x"B80A", x"0D00", x"A505", x"AB07", x"2495",
        x"2533", x"26E3", x"9F78", x"A068", x"A103", x"A6D8", x"A7D8", x"A8F0",
        x"A990", x"AA94", x"4118", x"3F00", x"4C00", x"7701", x"3B12",
        x"4F80", x"5080", x"5100", x"5222", x"535E", x"5480", x"589E",               -- matriz de color
        x"430A", x"44F0", x"4534", x"4658", x"4728", x"483A", x"5988", x"5A88",
        x"5B44", x"5C67", x"5D49", x"5E0E", x"6C0A", x"6D55", x"6E11", x"6F9F",
        x"6A40", x"0140", x"0260", x"4B09", x"C960", x"13E7");
end package;
