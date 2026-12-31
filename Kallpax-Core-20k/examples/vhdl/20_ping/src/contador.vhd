-- FPGAeduDesign · Kallpax Core-20k
-- 20 · Contador de 4 cifras decimales (BCD)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity contador is
    port (
        clk, suma : in  std_logic;
        valor     : out unsigned(15 downto 0)
    );
end entity;

architecture rtl of contador is
    signal v : unsigned(15 downto 0) := (others => '0');
begin
    process (clk)
        variable t : unsigned(15 downto 0);
    begin
        if rising_edge(clk) then
            if suma = '1' then
                t := v;
                for i in 0 to 3 loop
                    if t(4 * i + 3 downto 4 * i) = 9 then
                        t(4 * i + 3 downto 4 * i) := x"0";
                    else
                        t(4 * i + 3 downto 4 * i) := t(4 * i + 3 downto 4 * i) + 1;
                        exit;
                    end if;
                end loop;
                v <= t;
            end if;
        end if;
    end process;
    valor <= v;
end architecture;
