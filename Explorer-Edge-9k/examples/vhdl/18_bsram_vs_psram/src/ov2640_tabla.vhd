-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 18 · Registros de la OV2640: 320x240 en RGB565. Tomados del ejemplo camera_hdmi de Sipeed
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

-- Salida 320x240 (x"5A50", x"5B3C") a 34 cuadros/s (x"1180") con PCLK de 13,5 MHz (x"D304")
-- Filtro contra el parpadeo de las lámparas: líneas que caben en 1/100 s (x"4FE3") y 1/120 s (x"50BD")
package ov2640_tabla is
    type tabla_t is array (0 to 230) of std_logic_vector(15 downto 0);   -- registro y valor
    constant TABLA : tabla_t := (
        x"FF01", x"1280", x"FF00", x"2CFF", x"2EDF", x"FF01", x"3C32", x"1180",
        x"0902", x"0428", x"13E5", x"1448", x"1500", x"2C0C", x"3378", x"3A33",
        x"3BFB", x"3E00", x"4311", x"1610", x"3902", x"3588", x"220A", x"3740",
        x"2300", x"34A0", x"0602", x"0688", x"07C0", x"0DB7", x"0E01", x"4C00",
        x"4A81", x"2199", x"2440", x"2538", x"2682", x"4800", x"4900", x"5C00",
        x"6300", x"4600", x"4700", x"0C3A", x"5D55", x"5E7D", x"5F7D", x"6055",
        x"6170", x"6280", x"7C05", x"2080", x"2830", x"6C00", x"6D80", x"6E00",
        x"7002", x"7194", x"73C1", x"3D34", x"5A57", x"4FE3", x"50BD", x"FF00",
        x"E57F", x"F9C0", x"4124", x"E014", x"76FF", x"33A0", x"4220", x"4318",
        x"4C00", x"87D0", x"883F", x"D703", x"D910", x"D382", x"C808", x"C980",
        x"7C00", x"7D00", x"7C03", x"7D48", x"7D48", x"7C08", x"7D20", x"7D10",
        x"7D0E", x"9000", x"910E", x"911A", x"9131", x"915A", x"9169", x"9175",
        x"917E", x"9188", x"918F", x"9196", x"91A3", x"91AF", x"91C4", x"91D7",
        x"91E8", x"9120", x"9200", x"9306", x"93E3", x"9303", x"9303", x"9300",
        x"9302", x"9300", x"9300", x"9300", x"9300", x"9300", x"9300", x"9300",
        x"9600", x"9708", x"9719", x"9702", x"970C", x"9724", x"9730", x"9728",
        x"9726", x"9702", x"9798", x"9780", x"9700", x"9700", x"A400", x"A800",
        x"C511", x"C651", x"BF80", x"C710", x"B666", x"B8A5", x"B764", x"B97C",
        x"B3AF", x"B497", x"B5FF", x"B0C5", x"B194", x"B20F", x"C45C", x"A600",
        x"A720", x"A7D8", x"A71B", x"A731", x"A700", x"A718", x"A720", x"A7D8",
        x"A719", x"A731", x"A700", x"A718", x"A720", x"A7D8", x"A719", x"A731",
        x"A700", x"A718", x"7F00", x"E51F", x"E177", x"DD7F", x"C20E", x"FF01",
        x"FF00", x"E004", x"DA08", x"D703", x"E177", x"E000", x"FF00", x"0501",
        x"5A50", x"5B3C", x"5C00", x"FF01", x"1180", x"FF01", x"1240", x"030A",
        x"3209", x"1711", x"1843", x"1900", x"1A4B", x"3D38", x"35DA", x"221A",
        x"37C3", x"34C0", x"0688", x"0D87", x"0E41", x"4203", x"FF00", x"0501",
        x"E004", x"C064", x"C14B", x"8C00", x"5300", x"5400", x"51C8", x"5296",
        x"5500", x"5700", x"863D", x"5080", x"D304", x"0500", x"E000", x"FF00",
        x"0500", x"FF00", x"E004", x"DA08", x"D703", x"E177", x"E000");
end package;
