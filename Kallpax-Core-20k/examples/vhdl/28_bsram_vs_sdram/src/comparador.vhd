-- FPGAeduDesign · Kallpax Core-20k
-- 28 · Elige qué memoria se ve en cada lado y escribe los rótulos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparador is
    port (
        x            : in  natural range 0 to 799;      -- píxel que corresponde a los colores de entrada
        y            : in  natural range 0 to 524;
        solo_bsram   : in  std_logic;
        solo_sdram   : in  std_logic;
        bsram, sdram : in  std_logic_vector(23 downto 0);
        color        : out std_logic_vector(23 downto 0)
    );
end entity;

architecture rtl of comparador is
    -- Colores en Y, Cb, Cr
    constant NEGRO  : std_logic_vector(23 downto 0) := x"008080";
    constant BLANCO : std_logic_vector(23 downto 0) := x"FF8080";

    -- Letras de 5x7, una columna por byte: B, D, S, R, A, M
    type fuente_t is array (0 to 29) of std_logic_vector(7 downto 0);
    constant FUENTE : fuente_t := (
        x"7F", x"49", x"49", x"49", x"36",   x"7F", x"41", x"41", x"22", x"1C",
        x"46", x"49", x"49", x"49", x"31",   x"7F", x"09", x"19", x"29", x"46",
        x"7E", x"11", x"11", x"11", x"7E",   x"7F", x"02", x"0C", x"02", x"7F");
    constant ARRIBA : natural := 16;                     -- los rótulos miden 120 x 28 píxeles
    constant IZQ    : natural := 100;
    constant DER    : natural := 420;
begin
    process (x, y, solo_bsram, solo_sdram, bsram, sdram)
        variable partido, derecha, rotulo : boolean;
        variable p, letra, col            : natural range 0 to 1023;
    begin
        partido := solo_bsram = solo_sdram;              -- ninguno (o los dos): pantalla partida
        if partido then
            derecha := x >= 320;
        else
            derecha := solo_sdram = '1';
        end if;
        if derecha then color <= sdram; else color <= bsram; end if;

        rotulo := false;
        p      := 0;
        if x >= IZQ and x < IZQ + 120 and (partido or not derecha) then
            p := x - IZQ;  rotulo := true;               -- "BSRAM"
        elsif x >= DER and x < DER + 120 and (partido or derecha) then
            p := x - DER;  rotulo := true;               -- "SDRAM"
        end if;
        if rotulo and y >= ARRIBA - 4 and y < ARRIBA + 32 then
            color <= NEGRO;                            -- fondo negro
            if p < 24 then                               -- cada letra ocupa 24 píxeles
                if x >= DER then letra := 2; else letra := 0; end if;
            elsif p < 48 then if x >= DER then letra := 1; else letra := 2; end if;  p := p - 24;
            elsif p < 72 then letra := 3;  p := p - 48;
            elsif p < 96 then letra := 4;  p := p - 72;
            else              letra := 5;  p := p - 96;
            end if;
            col := p / 4;
            if y >= ARRIBA and y < ARRIBA + 28 and col < 5 then
                if FUENTE(letra * 5 + col)((y - ARRIBA) / 4) = '1' then
                    color <= BLANCO;
                end if;
            end if;
        end if;

        if partido and (x = 319 or x = 320) then
            color <= BLANCO;                            -- línea divisoria
        end if;
    end process;
end architecture;
