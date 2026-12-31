-- FPGAeduDesign · Kallpax Core-20k
-- 20 · Memoria de una trama (2 KB en BSRAM)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memoria is
    port (
        clk     : in  std_logic;
        escribe : in  std_logic;
        dir_e   : in  unsigned(10 downto 0);
        dato_e  : in  std_logic_vector(7 downto 0);
        dir_l   : in  unsigned(10 downto 0);
        dato_l  : out std_logic_vector(7 downto 0)     -- llega un ciclo después
    );
end entity;

architecture rtl of memoria is
    type ram_t is array (0 to 2047) of std_logic_vector(7 downto 0);
    signal ram : ram_t;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if escribe = '1' then
                ram(to_integer(dir_e)) <= dato_e;
            end if;
            dato_l <= ram(to_integer(dir_l));
        end if;
    end process;
end architecture;
