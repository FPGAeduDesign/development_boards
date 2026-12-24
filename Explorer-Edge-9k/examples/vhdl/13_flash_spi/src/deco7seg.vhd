-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 13 · Decodificador de 0-F a 7 segmentos (se encienden con 1)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity deco7seg is
    port (
        num : in  std_logic_vector(3 downto 0);
        seg : out std_logic_vector(7 downto 0)     -- punto G F E D C B A
    );
end entity;

architecture rtl of deco7seg is
begin
    with num select seg <=
        x"3F" when x"0",  x"06" when x"1",  x"5B" when x"2",  x"4F" when x"3",
        x"66" when x"4",  x"6D" when x"5",  x"7D" when x"6",  x"07" when x"7",
        x"7F" when x"8",  x"6F" when x"9",  x"77" when x"A",  x"7C" when x"B",
        x"39" when x"C",  x"5E" when x"D",  x"79" when x"E",  x"71" when others;
end architecture;
