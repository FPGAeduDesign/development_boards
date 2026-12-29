-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 18 · Mediana de las tres últimas medidas: descarta una lectura suelta que se escape
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity filtro is
    port (
        clk    : in  std_logic;
        nueva  : in  std_logic;                        -- pulso: hay una medida nueva
        medida : in  unsigned(15 downto 0);            -- cuatro cifras BCD (se ordenan igual que el número)
        estable: out unsigned(15 downto 0)
    );
end entity;

architecture rtl of filtro is
    signal a, b, c : unsigned(15 downto 0) := (others => '0');
    signal ab, bc, ac : boolean;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if nueva = '1' then
                a <= medida; b <= a; c <= b;
            end if;
        end if;
    end process;

    ab <= a < b;
    bc <= b < c;
    ac <= a < c;
    estable <= b when ab = bc else                     -- b queda en medio
               a when ab /= ac else
               c;
end architecture;
