-- FPGAeduDesign · Kallpax Core-20k
-- 08 · PWM de 8 bits: la salida está en 1 durante 'nivel' de cada 256 pasos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pwm is
    port (
        cuenta : in  unsigned(7 downto 0);             -- diente de sierra común
        nivel  : in  unsigned(7 downto 0);             -- 0 apagado, 255 casi siempre encendido
        salida : out std_logic
    );
end entity;

architecture rtl of pwm is
begin
    salida <= '1' when nivel > cuenta else '0';
end architecture;
