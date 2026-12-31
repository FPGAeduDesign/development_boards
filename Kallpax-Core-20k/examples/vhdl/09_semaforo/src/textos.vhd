-- FPGAeduDesign · Kallpax Core-20k
-- 09 · Qué dice cada línea de la OLED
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
        luces  : in  std_logic_vector(2 downto 0);
        quedan : in  natural range 0 to 9;
        car    : out character;
        col    : out natural range 0 to 7
    );
end entity;

architecture rtl of textos is
begin
    process (clk)
        constant CIFRAS : string(1 to 10) := "0123456789";
        variable pos   : natural range 0 to 15;
        variable linea : string(1 to 16);
    begin
        if rising_edge(clk) then
            pos := to_integer(x(6 downto 3));
            col <= to_integer(x(2 downto 0));
            case to_integer(pag) is
                when 0 => linea := "    SEMAFORO    ";
                when 2 =>
                    case luces is
                        when "100"  => linea := "AUTOS: VERDE    ";
                        when "010"  => linea := "AUTOS: AMARILLO ";
                        when others => linea := "AUTOS: ROJO     ";
                    end case;
                when 4 =>
                    if luces = "001" then linea := "PEATON: CRUCE   ";
                    else linea := "PEATON: ESPERE  ";
                    end if;
                when 6 => linea := "FALTAN:         ";
                when 7 => linea := "S1: PEDIR PASO  ";
                when others => linea := "                ";
            end case;
            car <= linea(pos + 1);
            if pag = 6 and pos = 8 then
                car <= CIFRAS(quedan + 1);
            end if;
        end if;
    end process;
end architecture;
