-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 12 · Qué se dibuja en cada byte de la OLED (128 columnas x 4 u 8 páginas)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pantalla is
    generic (FILAS : positive := 64);
    port (
        x   : in  unsigned(6 downto 0);                -- columna
        pag : in  unsigned(2 downto 0);                -- franja de 8 píxeles
        bcd : in  unsigned(15 downto 0);
        mv  : in  unsigned(11 downto 0);
        px  : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of pantalla is
    type paginas_t is record titulo, alta, baja, barra : natural range 0 to 7; end record;

    function reparto return paginas_t is              -- qué página ocupa cada cosa
    begin
        if FILAS = 32 then return (0, 1, 2, 3); end if;
        return (1, 3, 4, 6);
    end function;

    constant P : paginas_t := reparto;
    -- Letras de 5x7, una columna por byte: 0-9, espacio, punto, V, A, D, C
    type fuente_t is array (0 to 79) of std_logic_vector(7 downto 0);
    constant FUENTE : fuente_t := (
        x"3E", x"51", x"49", x"45", x"3E",   x"00", x"42", x"7F", x"40", x"00",
        x"42", x"61", x"51", x"49", x"46",   x"21", x"41", x"45", x"4B", x"31",
        x"18", x"14", x"12", x"7F", x"10",   x"27", x"45", x"45", x"45", x"39",
        x"3C", x"4A", x"49", x"49", x"30",   x"01", x"71", x"09", x"05", x"03",
        x"36", x"49", x"49", x"49", x"36",   x"06", x"49", x"49", x"29", x"1E",
        x"00", x"00", x"00", x"00", x"00",   x"00", x"60", x"60", x"00", x"00",
        x"1F", x"20", x"40", x"20", x"1F",   x"7E", x"11", x"11", x"11", x"7E",
        x"7F", x"41", x"41", x"22", x"1C",   x"3E", x"41", x"41", x"41", x"22");

    function columna (letra : natural; col : natural) return std_logic_vector is
    begin
        if col > 4 then
            return x"00";                              -- separación entre letras
        end if;
        return FUENTE(letra * 5 + col);
    end function;

    function doble (mitad : std_logic_vector(3 downto 0)) return std_logic_vector is
    begin
        return mitad(3) & mitad(3) & mitad(2) & mitad(2) & mitad(1) & mitad(1) & mitad(0) & mitad(0);
    end function;
begin
    process (x, pag, bcd, mv)
        variable pos   : natural range 0 to 127;
        variable letra : natural range 0 to 15;
        variable g     : std_logic_vector(7 downto 0);
    begin
        px    <= x"00";
        pos   := to_integer(x);
        letra := 10;
        if pag = P.titulo then                                -- título "ADC A0"
            case pos / 8 is
                when 5      => letra := 13;
                when 6      => letra := 14;
                when 7      => letra := 15;
                when 9      => letra := 13;
                when 10     => letra := 0;
                when others => letra := 10;
            end case;
            px <= columna(letra, pos mod 8);
        elsif (pag = P.alta or pag = P.baja) and pos >= 8 and pos < 120 then  -- "1.650 V" al doble
            case (pos - 8) / 16 is
                when 0      => letra := to_integer(bcd(15 downto 12));
                when 1      => letra := 11;
                when 2      => letra := to_integer(bcd(11 downto 8));
                when 3      => letra := to_integer(bcd(7 downto 4));
                when 4      => letra := to_integer(bcd(3 downto 0));
                when 6      => letra := 12;
                when others => letra := 10;
            end case;
            g := columna(letra, ((pos - 8) mod 16) / 2);
            if pag = P.alta then
                px <= doble(g(3 downto 0));
            else
                px <= doble(g(7 downto 4));
            end if;
        elsif pag = P.barra and pos < to_integer(mv(11 downto 5)) then    -- barra: 1 columna = 32 mV
            px <= x"7E";
        end if;
    end process;
end architecture;
