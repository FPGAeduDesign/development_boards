-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 08 · PWM de 8 bits: la salida está en 1 durante "nivel" de cada 256 ciclos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity pwm is
    port (
        clk    : in  std_logic;
        rst    : in  std_logic;
        nivel  : in  natural range 0 to 255;
        salida : out std_logic
    );
end entity;

architecture rtl of pwm is
    signal cuenta : natural range 0 to 255 := 0;
begin
    process (clk, rst)
    begin
        if rst = '1' then
            cuenta <= 0;
        elsif rising_edge(clk) then
            if cuenta = 255 then
                cuenta <= 0;
            else
                cuenta <= cuenta + 1;
            end if;
        end if;
    end process;

    salida <= '1' when nivel > cuenta else '0';
end architecture;
