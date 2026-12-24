-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 10 · Transmisor serie: envía un byte (8 datos, sin paridad, 1 parada)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity transmisor is
    generic (CICLOS_BIT : positive);                 -- reloj / baudios
    port (
        clk    : in  std_logic;
        enviar : in  std_logic;                      -- '1' con un dato válido
        dato   : in  std_logic_vector(7 downto 0);
        listo  : out std_logic;                      -- '1' cuando puede aceptar otro
        tx     : out std_logic
    );
end entity;

architecture rtl of transmisor is
    signal trama  : std_logic_vector(9 downto 0) := (others => '1');  -- parada, dato, inicio
    signal quedan : natural range 0 to 10 := 0;                       -- bits por enviar
    signal cuenta : natural range 0 to CICLOS_BIT - 1 := 0;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if quedan = 0 then
                if enviar = '1' then
                    trama  <= '1' & dato & '0';
                    quedan <= 10;
                    cuenta <= 0;
                end if;
            elsif cuenta /= CICLOS_BIT - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                trama  <= '1' & trama(9 downto 1);   -- primero el bit menos significativo
                quedan <= quedan - 1;
            end if;
        end if;
    end process;

    tx    <= trama(0);
    listo <= '1' when quedan = 0 else '0';
end architecture;
