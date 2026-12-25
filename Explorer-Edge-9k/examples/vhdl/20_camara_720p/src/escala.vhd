-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 20 · Amplía 320x240 por 3 (960x720): traduce el píxel del monitor al de la imagen
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity escala is
    port (
        clk    : in  std_logic;                          -- reloj de píxel
        x      : in  natural range 0 to 1665;
        y      : in  natural range 0 to 755;
        -- posición como la espera "cuadros" (que dibuja cada píxel guardado en 2x2)
        xv     : out natural range 0 to 799;             -- 0 solo una vez por línea: ahí pide
        yv     : out natural range 0 to 524;             -- par solo en la primera de las 3 líneas
        dentro : out std_logic                           -- '1' donde hay imagen
    );
end entity;

architecture rtl of escala is
    constant IZQ : natural := 160;                       -- franjas negras de (1280 - 960) / 2
    constant DER : natural := 1120;
    signal col   : natural range 0 to 319 := 0;
    signal fila  : natural range 0 to 250 := 0;
    signal tx    : natural range 0 to 2 := 0;            -- repetición del píxel
    signal ty    : natural range 0 to 2 := 0;            -- repetición de la línea
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if x = IZQ - 1 then
                col <= 0;  tx <= 0;
            elsif x >= IZQ and x < DER - 1 then
                if tx = 2 then tx <= 0;  col <= col + 1; else tx <= tx + 1; end if;
            end if;

            if x = 1665 then                             -- fin de línea
                if y = 755 then
                    fila <= 0;  ty <= 0;
                elsif ty = 2 then
                    ty <= 0;
                    if fila /= 250 then fila <= fila + 1; end if;
                else
                    ty <= ty + 1;
                end if;
            end if;

            if x = 0 then
                xv <= 0;
            elsif x >= IZQ and x < DER then
                xv <= 2 * col + 1;
            else
                xv <= 799;
            end if;

            if y >= 720 then
                yv <= 524;
            elsif ty = 0 then
                yv <= 2 * fila;
            else
                yv <= 2 * fila + 1;
            end if;

            if x >= IZQ and x < DER and y < 720 then dentro <= '1'; else dentro <= '0'; end if;
        end if;
    end process;
end architecture;
