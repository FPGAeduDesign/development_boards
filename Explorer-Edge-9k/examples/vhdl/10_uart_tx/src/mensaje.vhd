-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 10 · Mensaje: entrega los caracteres del texto, uno por uno
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mensaje is
    port (
        clk     : in  std_logic;
        empezar : in  std_logic;                     -- pulso: enviar el texto
        listo   : in  std_logic;                     -- el transmisor está libre
        enviar  : out std_logic;
        dato    : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of mensaje is
    constant TEXTO : string := "Hola desde la Explorer Edge-9k" & CR & LF;
    signal indice : positive range 1 to TEXTO'length := 1;
    signal activo : std_logic := '0';
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if activo = '0' then
                indice <= 1;
                activo <= empezar;
            elsif listo = '1' then                   -- el carácter actual ya fue tomado
                if indice = TEXTO'length then
                    activo <= '0';
                else
                    indice <= indice + 1;
                end if;
            end if;
        end if;
    end process;

    enviar <= activo;
    dato   <= std_logic_vector(to_unsigned(character'pos(TEXTO(indice)), 8));
end architecture;
