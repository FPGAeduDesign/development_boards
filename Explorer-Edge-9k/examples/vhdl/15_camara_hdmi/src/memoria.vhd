-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 15 · Memoria de un cuadro: la cámara escribe con su reloj, la pantalla lee con el suyo
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memoria is
    port (
        reloj_e  : in  std_logic;
        escribir : in  std_logic;
        dir_e    : in  unsigned(14 downto 0);
        entra    : in  std_logic_vector(15 downto 0);
        reloj_l  : in  std_logic;
        dir_l    : in  unsigned(14 downto 0);
        sale     : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of memoria is
    type ram_t is array (0 to 19199) of std_logic_vector(15 downto 0);   -- 160 x 120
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
