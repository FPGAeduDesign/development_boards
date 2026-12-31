-- FPGAeduDesign · Kallpax Core-20k
-- 12 · Qué se dibuja en cada byte de la OLED (128 columnas x 8 páginas)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pantalla is
    port (
        clk : in  std_logic;
        x   : in  unsigned(6 downto 0);                -- columna
        pag : in  unsigned(2 downto 0);                -- franja de 8 píxeles
        px  : out std_logic_vector(7 downto 0)         -- bit 0 = píxel de arriba
    );
end entity;

architecture rtl of pantalla is
    signal letra : character := ' ';
    signal col   : natural range 0 to 7 := 0;
    signal fila  : natural range 0 to 7 := 0;
    -- Cambia aquí el texto: 16 letras por línea, en mayúsculas, números, espacio y guion
    constant LINEA_1 : string(1 to 16) := " FPGAEDUDESIGN  ";
    constant GRANDE  : string(1 to 8)  := "KALLPAX ";   -- letras al doble de tamaño
    constant LINEA_2 : string(1 to 16) := "    CORE-20K    ";
    constant LINEA_3 : string(1 to 16) := "  CUSCO - PERU  ";

    -- Letras de 5x7: cada una son 5 columnas de 8 bits, de izquierda a derecha
    type fuente_t is array (0 to 37) of std_logic_vector(39 downto 0);
    constant FUENTE : fuente_t := (
        x"7E1111117E", x"7F49494936", x"3E41414122", x"7F4141221C", x"7F49494941", x"7F09090901",   -- A B C D E F
        x"3E4149497A", x"7F0808087F", x"00417F4100", x"2040413F01", x"7F08142241", x"7F40404040",   -- G H I J K L
        x"7F020C027F", x"7F0408107F", x"3E4141413E", x"7F09090906", x"3E4151215E", x"7F09192946",   -- M N O P Q R
        x"4649494931", x"01017F0101", x"3F4040403F", x"1F2040201F", x"3F4038403F", x"6314081463",   -- S T U V W X
        x"0708700807", x"6151494543", x"3E5149453E", x"00427F4000", x"4261514946", x"2141454B31",   -- Y Z 0 1 2 3
        x"1814127F10", x"2745454539", x"3C4A494930", x"0171090503", x"3649494936", x"064949291E",   -- 4 5 6 7 8 9
        x"0808080808", x"0000000000");   -- - espacio

    function columna (c : character; col : natural) return std_logic_vector is
        variable n : natural range 0 to 37 := 37;
    begin
        case c is
            when 'A' to 'Z' => n := character'pos(c) - character'pos('A');
            when '0' to '9' => n := 26 + character'pos(c) - character'pos('0');
            when '-'        => n := 36;
            when others     => n := 37;
        end case;
        case col is
            when 0      => return FUENTE(n)(39 downto 32);
            when 1      => return FUENTE(n)(31 downto 24);
            when 2      => return FUENTE(n)(23 downto 16);
            when 3      => return FUENTE(n)(15 downto 8);
            when 4      => return FUENTE(n)(7 downto 0);
            when others => return x"00";               -- separación entre letras
        end case;
    end function;

    function doble (mitad : std_logic_vector(3 downto 0)) return std_logic_vector is
    begin
        return mitad(3) & mitad(3) & mitad(2) & mitad(2) & mitad(1) & mitad(1) & mitad(0) & mitad(0);
    end function;
begin
    -- Dos etapas con registro, para llegar a 100 MHz (cada byte dura miles de ciclos)
    process (clk)                                      -- 1: qué letra y qué columna toca
        variable pos : natural range 0 to 127;
    begin
        if rising_edge(clk) then
            pos   := to_integer(x);
            letra <= ' ';
            col   <= pos mod 8;
            fila  <= to_integer(pag);
            case to_integer(pag) is
                when 0 => letra <= LINEA_1(pos / 8 + 1);
                when 2 | 3 =>
                    letra <= GRANDE(pos / 16 + 1);
                    col   <= (pos mod 16) / 2;
                when 4 => letra <= LINEA_2(pos / 8 + 1);
                when 6 => letra <= LINEA_3(pos / 8 + 1);
                when others => null;
            end case;
        end if;
    end process;

    process (clk)                                      -- 2: sus píxeles
        variable g : std_logic_vector(7 downto 0);
    begin
        if rising_edge(clk) then
            g := columna(letra, col);
            case fila is
                when 2      => px <= doble(g(3 downto 0));
                when 3      => px <= doble(g(7 downto 4));
                when 7      => px <= x"80";            -- raya en el borde inferior
                when others => px <= g;
            end case;
        end if;
    end process;
end architecture;
