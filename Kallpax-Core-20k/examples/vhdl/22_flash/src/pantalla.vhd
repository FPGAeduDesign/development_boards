-- FPGAeduDesign · Kallpax Core-20k
-- 22 · Qué se dibuja en la OLED: lo leído de la Flash
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity pantalla is
    port (
        clk    : in  std_logic;
        x      : in  unsigned(6 downto 0);             -- columna
        pag    : in  unsigned(2 downto 0);             -- línea de texto
        datos  : in  datos_t;
        listo  : in  std_logic;
        direccion : in unsigned(15 downto 0);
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
    signal col, col_2, col_3 : natural range 0 to 7 := 0;

    type octetos_t is array (0 to LEIDOS - 1) of std_logic_vector(7 downto 0);
    signal octetos : octetos_t;                        -- 'datos' repartido byte a byte
    signal cual    : natural range 0 to LEIDOS - 1 := 0;
    signal alta, es_cifra, es_cifra_2, alta_2 : boolean := false;
    signal letra_2 : character := ' ';
    signal octeto  : std_logic_vector(7 downto 0) := x"00";
begin
    -- Tres etapas con registro, para llegar a 100 MHz (cada byte dura miles de ciclos)
    reparto : for n in 0 to LEIDOS - 1 generate
        octetos(n) <= datos(datos'high - 8 * n downto datos'high - 8 * n - 7);
    end generate;

    -- Cuatro etapas con registro, para llegar a 100 MHz (cada byte dura miles de ciclos)
    process (clk)                                      -- 1: qué texto toca, o qué cifra de qué byte
        variable pos   : natural range 0 to 15;
        variable linea : string(1 to 16);
    begin
        if rising_edge(clk) then
            pos := to_integer(x(6 downto 3));
            col <= to_integer(x(2 downto 0));
            case to_integer(pag) is
                when 0 => linea := "FLASH SPI       ";
                when 1 => linea := "ID              ";
                when 2 =>
                    case octetos(2) is                 -- el tercer byte es el tamaño: 2 elevado a él
                        when x"14"  => linea := "TAMANO 1 MB     ";
                        when x"15"  => linea := "TAMANO 2 MB     ";
                        when x"16"  => linea := "TAMANO 4 MB     ";
                        when x"17"  => linea := "TAMANO 8 MB     ";
                        when x"18"  => linea := "TAMANO 16 MB    ";
                        when others => linea := "TAMANO NO SE    ";
                    end case;
                when 3 => linea := "NUMERO UNICO    ";
                when 5 => linea := "DIRECCION 00    ";
                when 7 =>
                    if listo = '0' then linea := "LEYENDO         ";
                    elsif octetos(0) = x"00" or octetos(0) = x"FF" then linea := "SIN RESPUESTA   ";
                    elsif direccion = RELLENO then linea := "FLASH VACIA     ";
                    else linea := "CORRECTO        ";
                    end if;
                when others => linea := "                ";
            end case;
            if pag = 5 and pos >= 12 then              -- la dirección, en hexadecimal
                letra <= hexa(std_logic_vector(direccion(15 - 4 * (pos - 12) downto 12 - 4 * (pos - 12))));
            else
                letra <= linea(pos + 1);
            end if;

            es_cifra <= false;
            alta     <= x(3) = '0';                    -- en las líneas 4 y 6, las columnas pares
            if pag = 1 then                            -- "ID   EF 40 17"
                es_cifra <= true;
                case pos is
                    when 5  => cual <= 0; alta <= true;
                    when 6  => cual <= 0; alta <= false;
                    when 8  => cual <= 1; alta <= true;
                    when 9  => cual <= 1; alta <= false;
                    when 11 => cual <= 2; alta <= true;
                    when 12 => cual <= 2; alta <= false;
                    when others => es_cifra <= false;
                end case;
            elsif pag = 4 then
                es_cifra <= true;
                cual     <= 3 + pos / 2;
            elsif pag = 6 then
                es_cifra <= true;
                cual     <= 11 + pos / 2;
            end if;
        end if;
    end process;

    process (clk)                                      -- 2: el byte elegido
    begin
        if rising_edge(clk) then
            octeto     <= octetos(cual);
            es_cifra_2 <= es_cifra;
            alta_2     <= alta;
            letra_2    <= letra;
            col_2      <= col;
        end if;
    end process;

    process (clk)                                      -- 3: su lugar en la fuente
    begin
        if rising_edge(clk) then
            col_3 <= col_2;
            if not es_cifra_2 then
                indice <= indice_de(letra_2);
            elsif alta_2 then
                indice <= indice_de(hexa(octeto(7 downto 4)));
            else
                indice <= indice_de(hexa(octeto(3 downto 0)));
            end if;
        end if;
    end process;

    process (clk)                                      -- 4: sus píxeles
    begin
        if rising_edge(clk) then
            px <= columna(indice, col_3);
        end if;
    end process;
end architecture;
