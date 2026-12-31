-- FPGAeduDesign · Kallpax Core-20k
-- 03 · Qué dice cada línea de la OLED
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity textos is
    port (
        clk : in  std_logic;
        x   : in  unsigned(6 downto 0);
        pag : in  unsigned(2 downto 0);                -- línea, de 0 a 7
        sw  : in  std_logic_vector(7 downto 0);
        bcd : in  std_logic_vector(11 downto 0);
        car : out character;
        col : out natural range 0 to 7
    );
end entity;

architecture rtl of textos is
    function cifra (v : std_logic_vector(3 downto 0)) return character is
        constant CIFRAS : string(1 to 16) := "0123456789ABCDEF";
    begin
        return CIFRAS(to_integer(unsigned(v)) + 1);
    end function;
begin
    process (clk)
        variable pos   : natural range 0 to 15;
        variable linea : string(1 to 16);
    begin
        if rising_edge(clk) then
            pos := to_integer(x(6 downto 3));
            col <= to_integer(x(2 downto 0));
            case to_integer(pag) is
                when 0 => linea := "SW8 A SW1       ";
                when 2 => linea := "BINARIO         ";
                when 4 => linea := "HEXADECIMAL     ";
                when 6 => linea := "DECIMAL         ";
                when others => linea := "                ";
            end case;
            car <= linea(pos + 1);
            if pag = 2 and pos >= 8 then               -- el bit de más peso a la izquierda
                car <= cifra("000" & sw(15 - pos));
            elsif pag = 4 and pos = 14 then
                car <= cifra(sw(7 downto 4));
            elsif pag = 4 and pos = 15 then
                car <= cifra(sw(3 downto 0));
            elsif pag = 6 and pos = 13 then
                car <= cifra(bcd(11 downto 8));
            elsif pag = 6 and pos = 14 then
                car <= cifra(bcd(7 downto 4));
            elsif pag = 6 and pos = 15 then
                car <= cifra(bcd(3 downto 0));
            end if;
        end if;
    end process;
end architecture;
