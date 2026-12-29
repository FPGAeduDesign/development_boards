-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 16 · Qué se dibuja en cada byte: tres líneas de 16 letras y una barra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pantalla is
    port (
        x   : in  unsigned(6 downto 0);                -- columna
        pag : in  unsigned(2 downto 0);                -- franja de 8 píxeles
        bcd : in  unsigned(15 downto 0);               -- segundos, cuatro cifras
        px  : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of pantalla is
    -- Cada letra ocupa 8 columnas; aquí van los números de letra de cada línea
    type linea_t is array (0 to 15) of natural range 0 to 27;
    constant TITULO   : linea_t := (10, 15, 22, 16, 12, 14, 13, 26, 13, 14, 24, 17, 16, 20, 10, 10);  -- "FPGAEDUDESIGN"
    constant PLACA    : linea_t := (14, 27, 22, 19, 21, 23, 14, 23, 10, 19, 17, 25, 14, 11, 1, 18);  -- "EXPLORER LITE-1K"
    constant SEGUNDOS : linea_t := (24, 14, 16, 26, 20, 13, 21, 24, 10, 10, 10, 10, 0, 0, 0, 0);  -- "SEGUNDOS    0000"

    -- Letras de 5x7, una columna por byte: 0123456789 -ADEFGIKLNOPRSTUX
    type fuente_t is array (0 to 139) of std_logic_vector(7 downto 0);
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
        x"63", x"14", x"08", x"14", x"63");
begin
    process (x, pag, bcd)
        variable columna : natural range 0 to 7;
        variable celda   : natural range 0 to 15;
        variable letra   : natural range 0 to 27;
    begin
        columna := to_integer(x(2 downto 0));
        celda   := to_integer(x(6 downto 3));
        letra   := 10;                                   -- espacio
        case to_integer(pag) is
            when 1 => letra := TITULO(celda);
            when 3 => letra := PLACA(celda);
            when 5 =>
                case celda is
                    when 12     => letra := to_integer(bcd(15 downto 12));
                    when 13     => letra := to_integer(bcd(11 downto 8));
                    when 14     => letra := to_integer(bcd(7 downto 4));
                    when 15     => letra := to_integer(bcd(3 downto 0));
                    when others => letra := SEGUNDOS(celda);
                end case;
            when others => null;
        end case;
        px <= x"00";                                   -- separación entre letras
        if columna < 5 then
            px <= FUENTE(letra * 5 + columna);
        end if;
        if to_integer(pag) = 7 then                    -- barra: una columna por segundo (00 a 99)
            px <= x"00";
            if to_integer(x) >= 14 and to_integer(x) - 14 < to_integer(bcd(7 downto 4)) * 10 + to_integer(bcd(3 downto 0)) then
                px <= x"3C";
            end if;
        end if;
    end process;
end architecture;
