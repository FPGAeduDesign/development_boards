-- FPGAeduDesign · Kallpax Core-20k
-- 15 · Melodía: "Estrellita", nota por nota, desde una memoria
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity melodia is
    generic (TIEMPO : positive);                       -- ciclos de reloj de una nota corta
    port (
        clk   : in  std_logic;
        nota  : out natural range 0 to 7;
        suena : out std_logic
    );
end entity;

architecture rtl of melodia is
    constant ULTIMA : natural := 41;
    type cancion_t is array (0 to ULTIMA) of natural range 0 to 7;
    -- Seis frases de 7 notas; la última de cada frase dura el doble
    constant CANCION : cancion_t := (
        0, 0, 4, 4, 5, 5, 4,
        3, 3, 2, 2, 1, 1, 0,
        4, 4, 3, 3, 2, 2, 1,
        4, 4, 3, 3, 2, 2, 1,
        0, 0, 4, 4, 5, 5, 4,
        3, 3, 2, 2, 1, 1, 0);
    signal indice : natural range 0 to ULTIMA := 0;
    signal cuenta : natural range 0 to TIEMPO - 1 := 0;
    signal parte  : natural range 0 to 13 := 0;        -- partes de una nota o de la pausa final
    signal pausa  : std_logic := '0';
    signal fin    : natural range 1 to 13 := 1;
begin
    -- Partes (de TIEMPO ciclos) que dura lo actual: nota corta 2, larga 4, pausa final 14
    process (clk)
    begin
        if rising_edge(clk) then
            fin <= 1;
            if pausa = '1' then
                fin <= 13;
            elsif indice mod 7 = 6 then
                fin <= 3;
            end if;

            suena <= '0';
            if pausa = '0' and not (parte = fin and cuenta > TIEMPO / 2) then
                suena <= '1';                          -- un corte al final separa las notas
            end if;
            nota <= CANCION(indice);

            if cuenta /= TIEMPO - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if parte < fin then
                    parte <= parte + 1;
                else
                    parte <= 0;
                    if pausa = '1' then
                        pausa <= '0';
                    elsif indice = ULTIMA then
                        indice <= 0;
                        pausa  <= '1';
                    else
                        indice <= indice + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;
end architecture;
