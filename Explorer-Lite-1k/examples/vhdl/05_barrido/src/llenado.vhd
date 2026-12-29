-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 05 · Llenado: enciende los LEDs uno a uno y alterna el sentido
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity llenado is
    port (
        clk   : in  std_logic;
        paso  : in  std_logic;  -- avanza cuando vale '1'
        leds  : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of llenado is
    signal registro : std_logic_vector(3 downto 0) := (others => '0');
    signal sube     : std_logic := '1';  -- '1': de LED4 a LED7
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if paso = '1' then
                if registro = x"F" then
                    registro <= (others => '0');
                    sube     <= not sube;
                elsif sube = '1' then
                    registro <= registro(2 downto 0) & '1';
                else
                    registro <= '1' & registro(3 downto 1);
                end if;
            end if;
        end if;
    end process;

    leds <= registro;
end architecture;
