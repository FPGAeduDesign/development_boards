-- FPGAeduDesign · Kallpax Core-20k
-- 13 · Qué se dibuja en la OLED: una línea por canal, "A0 3.299" y su barra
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
        activo : in  std_logic;                       -- el canal de esta línea está habilitado
        bcd    : in  unsigned(15 downto 0);           -- sus milivoltios
        barra  : in  unsigned(5 downto 0);            -- largo de su barra, 0 a 63
        px  : out std_logic_vector(7 downto 0)         -- bit 0 = píxel de arriba
    );
end entity;

architecture rtl of pantalla is
    signal letra : character := ' ';
    signal col   : natural range 0 to 7 := 0;
    signal en_barra, en_barra_2 : std_logic := '0';
    signal indice : natural range 0 to 37 := 37;
    signal col_2 : natural range 0 to 7 := 0;
    -- Letras de 5x7: cada una son 5 columnas de 8 bits, de izquierda a derecha
    type fuente_t is array (0 to 37) of std_logic_vector(39 downto 0);
    constant FUENTE : fuente_t := (
        x"7E1111117E", x"7F49494936", x"3E41414122", x"7F4141221C", x"7F49494941", x"7F09090901",   -- A B C D E F
        x"3E4149497A", x"7F0808087F", x"00417F4100", x"2040413F01", x"7F08142241", x"7F40404040",   -- G H I J K L
        x"7F020C027F", x"7F0408107F", x"3E4141413E", x"7F09090906", x"3E4151215E", x"7F09192946",   -- M N O P Q R
        x"4649494931", x"01017F0101", x"3F4040403F", x"1F2040201F", x"3F4038403F", x"6314081463",   -- S T U V W X
        x"0708700807", x"6151494543", x"3E5149453E", x"00427F4000", x"4261514946", x"2141454B31",   -- Y Z 0 1 2 3
        x"1814127F10", x"2745454539", x"3C4A494930", x"0171090503", x"3649494936", x"064949291E",   -- 4 5 6 7 8 9
        x"0060600000", x"0000000000");   -- . espacio

    function indice_de (c : character) return natural is
    begin
        case c is
            when 'A' to 'Z' => return character'pos(c) - character'pos('A');
            when '0' to '9' => return 26 + character'pos(c) - character'pos('0');
            when '.'        => return 36;
            when others     => return 37;
        end case;
    end function;

    function columna (n : natural; col : natural) return std_logic_vector is
    begin
        case col is
            when 0      => return FUENTE(n)(39 downto 32);
            when 1      => return FUENTE(n)(31 downto 24);
            when 2      => return FUENTE(n)(23 downto 16);
            when 3      => return FUENTE(n)(15 downto 8);
            when 4      => return FUENTE(n)(7 downto 0);
            when others => return x"00";               -- separación entre letras
        end case;
    end function;

begin
    -- Tres etapas con registro, para llegar a 100 MHz (cada byte dura miles de ciclos)
    process (clk)                                      -- 1: qué letra y qué columna toca
        variable pos : natural range 0 to 127;
        variable c   : character;
    begin
        if rising_edge(clk) then
            pos := to_integer(x);
            c   := ' ';
            col <= pos mod 8;
            en_barra <= '0';
            if activo = '1' and pos >= 64 and pos - 64 < to_integer(barra) then
                en_barra <= '1';
            end if;
            case pos / 8 is
                when 0 => c := 'A';
                when 1 => c := character'val(48 + to_integer(pag));
                when 3 => if activo = '1' then c := character'val(48 + to_integer(bcd(15 downto 12))); end if;
                when 4 => if activo = '1' then c := '.'; end if;
                when 5 => if activo = '1' then c := character'val(48 + to_integer(bcd(11 downto 8))); end if;
                when 6 => if activo = '1' then c := character'val(48 + to_integer(bcd(7 downto 4))); end if;
                when 7 => if activo = '1' then c := character'val(48 + to_integer(bcd(3 downto 0))); end if;
                when others => null;
            end case;
            letra <= c;
        end if;
    end process;

    process (clk)                                      -- 2: su lugar en la fuente
    begin
        if rising_edge(clk) then
            indice     <= indice_de(letra);
            col_2      <= col;
            en_barra_2 <= en_barra;
        end if;
    end process;

    process (clk)                                      -- 3: sus píxeles
    begin
        if rising_edge(clk) then
            if en_barra_2 = '1' then
                px <= x"3C";
            else
                px <= columna(indice, col_2);
            end if;
        end if;
    end process;
end architecture;
