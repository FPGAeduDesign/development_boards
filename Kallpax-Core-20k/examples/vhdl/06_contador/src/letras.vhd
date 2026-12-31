-- FPGAeduDesign · Kallpax Core-20k
-- 06 · Dibuja una letra de 5x7 en la OLED (igual en todos los ejemplos con texto)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity letras is
    port (
        clk : in  std_logic;
        car : in  character;                           -- qué letra
        col : in  natural range 0 to 7;                -- cuál de sus 8 columnas
        px  : out std_logic_vector(7 downto 0)         -- los 8 píxeles de esa columna
    );
end entity;

architecture rtl of letras is
    -- Cada letra son 5 columnas de 8 bits, de izquierda a derecha
    type fuente_t is array (0 to 38) of std_logic_vector(39 downto 0);
    constant FUENTE : fuente_t := (
        x"7E1111117E", x"7F49494936", x"3E41414122", x"7F4141221C", x"7F49494941", x"7F09090901",   -- A B C D E F
        x"3E4149497A", x"7F0808087F", x"00417F4100", x"2040413F01", x"7F08142241", x"7F40404040",   -- G H I J K L
        x"7F020C027F", x"7F0408107F", x"3E4141413E", x"7F09090906", x"3E4151215E", x"7F09192946",   -- M N O P Q R
        x"4649494931", x"01017F0101", x"3F4040403F", x"1F2040201F", x"3F4038403F", x"6314081463",   -- S T U V W X
        x"0708700807", x"6151494543", x"3E5149453E", x"00427F4000", x"4261514946", x"2141454B31",   -- Y Z 0 1 2 3
        x"1814127F10", x"2745454539", x"3C4A494930", x"0171090503", x"3649494936", x"064949291E",   -- 4 5 6 7 8 9
        x"0060600000", x"0036360000", x"0000000000");                                              -- . : espacio

    signal indice : natural range 0 to 38 := 38;
    signal col_2  : natural range 0 to 7 := 0;
begin
    process (clk)
    begin
        if rising_edge(clk) then                       -- 1: su lugar en la fuente
            case car is
                when 'A' to 'Z' => indice <= character'pos(car) - character'pos('A');
                when '0' to '9' => indice <= 26 + character'pos(car) - character'pos('0');
                when '.'        => indice <= 36;
                when ':'        => indice <= 37;
                when others     => indice <= 38;
            end case;
            col_2 <= col;
        end if;
    end process;

    process (clk)
    begin
        if rising_edge(clk) then                       -- 2: sus píxeles
            case col_2 is
                when 0      => px <= FUENTE(indice)(39 downto 32);
                when 1      => px <= FUENTE(indice)(31 downto 24);
                when 2      => px <= FUENTE(indice)(23 downto 16);
                when 3      => px <= FUENTE(indice)(15 downto 8);
                when 4      => px <= FUENTE(indice)(7 downto 0);
                when others => px <= x"00";            -- separación entre letras
            end case;
        end if;
    end process;
end architecture;
