-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 14 · Ocho barras de color verticales, de 80 píxeles cada una
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity barras is
    port (
        x       : in  natural range 0 to 799;
        r, g, b : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of barras is
    signal color : std_logic_vector(2 downto 0);      -- R G B
begin
    color <= "111" when x <  80 else                  -- blanco
             "110" when x < 160 else                  -- amarillo
             "011" when x < 240 else                  -- cian
             "010" when x < 320 else                  -- verde
             "101" when x < 400 else                  -- magenta
             "100" when x < 480 else                  -- rojo
             "001" when x < 560 else                  -- azul
             "000";                                   -- negro

    r <= (others => color(2));
    g <= (others => color(1));
    b <= (others => color(0));
end architecture;
