-- FPGAeduDesign · Kallpax Core-20k
-- 21 · Qué se dibuja en la OLED: avance, pasadas y errores
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pantalla is
    port (
        clk    : in  std_logic;
        x      : in  unsigned(6 downto 0);             -- columna
        pag    : in  unsigned(2 downto 0);             -- línea de texto
        fase   : in  unsigned(1 downto 0);
        avance : in  unsigned(6 downto 0);             -- parte recorrida de la memoria
        pasadas : in unsigned(15 downto 0);            -- en BCD
        errores : in unsigned(23 downto 0);            -- en BCD
        px     : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of pantalla is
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

    function hexa (v : std_logic_vector(3 downto 0)) return character is
        constant CIFRAS : string(1 to 16) := "0123456789ABCDEF";
    begin
        return CIFRAS(to_integer(unsigned(v)) + 1);
    end function;

    signal letra  : character := ' ';
    signal indice : natural range 0 to 37 := 37;
    signal col, col_2 : natural range 0 to 7 := 0;
    signal barra, barra_2 : std_logic := '0';
begin
    -- Tres etapas con registro, para llegar a 100 MHz (cada byte dura miles de ciclos)
    process (clk)                                      -- 1: qué letra y qué columna toca
        variable pos   : natural range 0 to 15;
        variable linea : string(1 to 16);
        variable c     : character;
    begin
        if rising_edge(clk) then
            pos := to_integer(x(6 downto 3));
            col <= to_integer(x(2 downto 0));
            case to_integer(pag) is
                when 0 => linea := "PRUEBA SDRAM 8MB";
                when 2 =>
                    case to_integer(fase) is
                        when 0      => linea := "ESCRIBIENDO     ";
                        when 1      => linea := "ESPERANDO       ";
                        when others => linea := "LEYENDO         ";
                    end case;
                when 5 => linea := "PASADAS         ";
                when 6 => linea := "ERRORES         ";
                when 7 =>
                    if errores /= 0 then linea := "HAY FALLAS      ";
                    elsif pasadas /= 0 then linea := "TODO BIEN       ";
                    else linea := "                ";
                    end if;
                when others => linea := "                ";
            end case;
            c := linea(pos + 1);
            if pag = 5 and pos >= 12 then
                c := hexa(std_logic_vector(pasadas(15 - 4 * (pos - 12) downto 12 - 4 * (pos - 12))));
            elsif pag = 6 and pos >= 10 then
                c := hexa(std_logic_vector(errores(23 - 4 * (pos - 10) downto 20 - 4 * (pos - 10))));
            end if;
            letra <= c;
            if pag = 3 and x <= avance then barra <= '1'; else barra <= '0'; end if;
        end if;
    end process;

    process (clk)                                      -- 2: su lugar en la fuente
    begin
        if rising_edge(clk) then
            indice <= indice_de(letra);
            col_2  <= col;
            barra_2 <= barra;
        end if;
    end process;

    process (clk)                                      -- 3: sus píxeles
    begin
        if rising_edge(clk) then
            if barra_2 = '1' then px <= x"7E"; else px <= columna(indice, col_2); end if;
        end if;
    end process;
end architecture;
