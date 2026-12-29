-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 13 · Cuenta segundos en cuatro cifras decimales (0000 a 9999)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity contador is
    generic (CICLOS : positive);                       -- ciclos de reloj en un segundo
    port (
        clk : in  std_logic;
        bcd : out unsigned(15 downto 0)
    );
end entity;

architecture rtl of contador is
    signal tiempo : natural range 0 to CICLOS - 1 := 0;
    signal cifras : unsigned(15 downto 0) := (others => '0');
begin
    process (clk)
        variable v : unsigned(15 downto 0);
    begin
        if rising_edge(clk) then
            if tiempo /= CICLOS - 1 then
                tiempo <= tiempo + 1;
            else
                tiempo <= 0;
                v := cifras;
                for i in 0 to 3 loop                   -- sumar 1 con acarreo decimal
                    if v(i * 4 + 3 downto i * 4) = 9 then
                        v(i * 4 + 3 downto i * 4) := x"0";
                    else
                        v(i * 4 + 3 downto i * 4) := v(i * 4 + 3 downto i * 4) + 1;
                        exit;
                    end if;
                end loop;
                cifras <= v;
            end if;
        end if;
    end process;
    bcd <= cifras;
end architecture;
