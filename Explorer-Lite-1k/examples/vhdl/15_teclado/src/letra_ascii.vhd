-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 15 · El carácter ASCII de cada tecla
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity letra_ascii is
    port (
        tecla : in  natural range 0 to 15;                 -- fila * 4 + columna
        letra : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of letra_ascii is
    type letras_t is array (0 to 15) of character;
    constant LETRA_DE : letras_t := ('1','2','3','A', '4','5','6','B', '7','8','9','C', '*','0','#','D');
begin
    letra <= std_logic_vector(to_unsigned(character'pos(LETRA_DE(tecla)), 8));
end architecture;
