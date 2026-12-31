-- FPGAeduDesign · Kallpax Core-20k
-- 26 · Memoria del color: 80x60 bloques, 8 bits de Cb y 8 de Cr
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memoria_color is
    port (
        reloj_e  : in  std_logic;
        escribir : in  std_logic;
        dir_e    : in  unsigned(12 downto 0);
        entra    : in  std_logic_vector(15 downto 0);
        reloj_l  : in  std_logic;
        dir_l    : in  unsigned(12 downto 0);
        sale     : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of memoria_color is
    type ram_t is array (0 to 4799) of std_logic_vector(15 downto 0);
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
