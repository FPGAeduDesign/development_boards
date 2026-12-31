-- FPGAeduDesign · Kallpax Core-20k
-- 25 · Registros de la OV7670: 640x480, YUV, 15 cuadros por segundo
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

package ov7670_tabla is
    type tabla_t is array (0 to 66) of std_logic_vector(15 downto 0);   -- registro y valor
    constant TABLA : tabla_t := (
        x"1280", x"1200", x"1100", x"6B0A", x"8C00", x"0400", x"40C0", x"3A04",
        x"3DC0", x"0C00", x"3E00", x"1428", x"1713", x"1801", x"32B6", x"1903",
        x"1A7B", x"030A", x"0E61", x"0F4B", x"1602", x"1E37", x"2102", x"2291",
        x"2907", x"330B", x"350B", x"371D", x"3871", x"392A", x"3C78", x"4D40",
        x"4E20", x"6900", x"7410", x"8D4F", x"8E00", x"8F00", x"9000", x"9100",
        x"9600", x"9A00", x"B084", x"B10C", x"B20E", x"B382", x"B80A", x"0D00",
        x"A505", x"AB07", x"2495", x"2533", x"26E3", x"9F78", x"A068", x"A103",
        x"A6D8", x"A7D8", x"A8F0", x"A990", x"AA94", x"4118", x"3F00", x"4C00",
        x"7701", x"3B12", x"13E5");
end package;
