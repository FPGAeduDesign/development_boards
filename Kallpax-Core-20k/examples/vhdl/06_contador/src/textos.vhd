-- FPGAeduDesign · Kallpax Core-20k
-- 06 · Qué dice cada línea de la OLED
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity textos is
    port (
        clk    : in  std_logic;
        x      : in  unsigned(6 downto 0);
        pag    : in  unsigned(2 downto 0);
        cuenta : in  unsigned(15 downto 0);            -- cuatro cifras BCD
        baja   : in  std_logic;
        car    : out character;
        col    : out natural range 0 to 7
    );
end entity;

architecture rtl of textos is
    function cifra (v : unsigned(3 downto 0)) return character is
        constant CIFRAS : string(1 to 16) := "0123456789ABCDEF";
    begin
        return CIFRAS(to_integer(v) + 1);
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
                when 0 => linea := "    CONTADOR    ";
                when 3 => linea := "                ";
                when 5 =>
                    if baja = '1' then linea := "SW1: BAJANDO    ";
                    else linea := "SW1: SUBIENDO   ";
                    end if;
                when 7 => linea := "S3: CERO        ";
                when others => linea := "                ";
            end case;
            car <= linea(pos + 1);
            if pag = 3 then
                case pos is
                    when 6 => car <= cifra(cuenta(15 downto 12));
                    when 7 => car <= cifra(cuenta(11 downto 8));
                    when 8 => car <= cifra(cuenta(7 downto 4));
                    when 9 => car <= cifra(cuenta(3 downto 0));
                    when others => null;
                end case;
            end if;
        end if;
    end process;
end architecture;
