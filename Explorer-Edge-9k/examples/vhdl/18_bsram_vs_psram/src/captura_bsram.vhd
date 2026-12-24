-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 18 · Captura para la BSRAM: de 320x240 guarda 1 de cada 2 píxeles (160x120)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity captura_bsram is
    port (
        pclk        : in  std_logic;                       -- reloj que entrega la cámara
        vsync, href : in  std_logic;
        d           : in  std_logic_vector(7 downto 0);
        cambiar     : in  std_logic;                       -- '1' intercambia los dos bytes
        escribir    : out std_logic;
        direccion   : out unsigned(14 downto 0);
        pixel       : out std_logic_vector(15 downto 0)    -- RGB565
    );
end entity;

architecture rtl of captura_bsram is
    signal vs_r, vs_a, hr_r, hr_a : std_logic := '0';
    signal d_r, primero           : std_logic_vector(7 downto 0) := (others => '0');
    signal segundo                : std_logic := '0';
    signal col, fila              : unsigned(9 downto 0) := (others => '0');
begin
    process (pclk)
        variable f : unsigned(14 downto 0);
    begin
        if rising_edge(pclk) then
            vs_r <= vsync;  hr_r <= href;  d_r <= d;
            vs_a <= vs_r;   hr_a <= hr_r;
            escribir <= '0';
            if vs_r = '1' and vs_a = '0' then              -- cuadro nuevo
                fila <= (others => '0');
            elsif hr_r = '0' and hr_a = '1' then           -- terminó una línea
                fila <= fila + 1;
            end if;
            if hr_r = '0' then
                col     <= (others => '0');
                segundo <= '0';
            else
                segundo <= not segundo;
                if segundo = '0' then
                    primero <= d_r;
                else
                    col <= col + 1;
                    if col(0) = '0' and fila(0) = '0' and col < 320 and fila < 240 then
                        escribir  <= '1';
                        f         := resize(fila(8 downto 1), 15);
                        direccion <= shift_left(f, 7) + shift_left(f, 5) + col(8 downto 1);  -- fila x 160 + columna
                        if cambiar = '1' then
                            pixel <= d_r & primero;
                        else
                            pixel <= primero & d_r;
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;
end architecture;
