-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 24 · Memoria de línea: se escribe con un reloj y se lee con otro (una línea por mitad)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity linea is
    port (
        reloj_e  : in  std_logic;
        escribir : in  std_logic;
        dir_e    : in  unsigned(9 downto 0);
        entra    : in  std_logic_vector(31 downto 0);     -- dos píxeles
        reloj_l  : in  std_logic;
        dir_l    : in  unsigned(9 downto 0);
        sale     : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of linea is
    type ram_t is array (0 to 1023) of std_logic_vector(31 downto 0);
    signal ram : ram_t;
begin
    process (reloj_e)
    begin
        if rising_edge(reloj_e) then
            if escribir = '1' then
                ram(to_integer(dir_e)) <= entra;
            end if;
        end if;
    end process;

    process (reloj_l)
    begin
        if rising_edge(reloj_l) then
            sale <= ram(to_integer(dir_l));
        end if;
    end process;
end architecture;
