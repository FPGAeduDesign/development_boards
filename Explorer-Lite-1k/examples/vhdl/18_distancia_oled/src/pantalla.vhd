-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 18 · Qué se dibuja en la OLED: título, centímetros al doble de tamaño y una barra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pantalla is
    port (
        x              : in  unsigned(6 downto 0);     -- columna
        pag            : in  unsigned(2 downto 0);     -- franja de 8 píxeles
        um, ce, de, un : in  natural range 0 to 9;     -- milímetros
        px             : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of pantalla is
    type linea_t is array (0 to 15) of natural range 0 to 30;
    constant TITULO : linea_t := (10, 10, 10, 13, 17, 24, 25, 12, 20, 28, 17, 12, 10, 10, 10, 10);  -- "DISTANCIA"

    -- Letras de 5x7, una columna por byte: 0123456789 -ADEFGIKLNOPRSTUXCM.
    type fuente_t is array (0 to 154) of std_logic_vector(7 downto 0);
    constant FUENTE : fuente_t := (
        x"3E", x"51", x"49", x"45", x"3E",  x"00", x"42", x"7F", x"40", x"00",  x"42", x"61", x"51", x"49", x"46",
        x"21", x"41", x"45", x"4B", x"31",  x"18", x"14", x"12", x"7F", x"10",  x"27", x"45", x"45", x"45", x"39",
        x"3C", x"4A", x"49", x"49", x"30",  x"01", x"71", x"09", x"05", x"03",  x"36", x"49", x"49", x"49", x"36",
        x"06", x"49", x"49", x"29", x"1E",  x"00", x"00", x"00", x"00", x"00",  x"08", x"08", x"08", x"08", x"08",
        x"7E", x"11", x"11", x"11", x"7E",  x"7F", x"41", x"41", x"22", x"1C",  x"7F", x"49", x"49", x"49", x"41",
        x"7F", x"09", x"09", x"09", x"01",  x"3E", x"41", x"49", x"49", x"7A",  x"00", x"41", x"7F", x"41", x"00",
        x"7F", x"08", x"14", x"22", x"41",  x"7F", x"40", x"40", x"40", x"40",  x"7F", x"04", x"08", x"10", x"7F",
        x"3E", x"41", x"41", x"41", x"3E",  x"7F", x"09", x"09", x"09", x"06",  x"7F", x"09", x"19", x"29", x"46",
        x"46", x"49", x"49", x"49", x"31",  x"01", x"01", x"7F", x"01", x"01",  x"3F", x"40", x"40", x"40", x"3F",
        x"63", x"14", x"08", x"14", x"63",
        x"3E", x"41", x"41", x"41", x"22",  x"7F", x"02", x"0C", x"02", x"7F",
        x"00", x"60", x"60", x"00", x"00");
begin
    process (x, pag, um, ce, de, un)
        variable columna : natural range 0 to 7;
        variable celda   : natural range 0 to 15;
        variable letra   : natural range 0 to 30;
        variable grande  : boolean;
        variable b       : std_logic_vector(7 downto 0);
        variable largo   : natural range 0 to 100;
    begin
        grande := to_integer(pag) = 3 or to_integer(pag) = 4;
        if grande then                                -- letras de 16x16: cada punto, 2x2
            columna := to_integer(x(3 downto 1));
            celda   := to_integer(x(6 downto 4));
        else
            columna := to_integer(x(2 downto 0));
            celda   := to_integer(x(6 downto 3));
        end if;
        letra := 10;                                  -- espacio
        if to_integer(pag) = 1 then
            letra := TITULO(celda);
        elsif grande then
            case celda is                             -- "042.3 CM", sin ceros a la izquierda
                when 0      => if um /= 0 then letra := um; end if;
                when 1      => if um /= 0 or ce /= 0 then letra := ce; end if;
                when 2      => letra := de;
                when 3      => letra := 30;
                when 4      => letra := un;
                when 6      => letra := 28;
                when 7      => letra := 29;
                when others => null;
            end case;
        end if;
        b := x"00";
        if columna < 5 then
            b := FUENTE(letra * 5 + columna);
        end if;
        if to_integer(pag) = 3 then                   -- mitad de arriba
            px <= b(3) & b(3) & b(2) & b(2) & b(1) & b(1) & b(0) & b(0);
        elsif to_integer(pag) = 4 then                -- mitad de abajo
            px <= b(7) & b(7) & b(6) & b(6) & b(5) & b(5) & b(4) & b(4);
        else
            px <= b;
        end if;
        if to_integer(pag) = 6 then                   -- barra: un punto por centímetro, hasta 100
            largo := 100;                             -- cm = um*100 + ce*10 + de
            if um = 0 then
                largo := ce * 10 + de;
            end if;
            px <= x"00";
            if to_integer(x) >= 14 and to_integer(x) - 14 < largo then
                px <= x"3C";
            end if;
        end if;
    end process;
end architecture;
