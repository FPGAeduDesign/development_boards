-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 06 · Decodificador de 0-9 a 7 segmentos (se encienden con 1)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity deco7seg is
    port (
        valor : in  natural range 0 to 9;
        seg   : out std_logic_vector(7 downto 0)     -- punto G F E D C B A
    );
end entity;

architecture rtl of deco7seg is
begin
    with valor select seg <=
        x"3F" when 0,
        x"06" when 1,
        x"5B" when 2,
        x"4F" when 3,
        x"66" when 4,
        x"6D" when 5,
        x"7D" when 6,
        x"07" when 7,
        x"7F" when 8,
        x"6F" when 9;
end architecture;
