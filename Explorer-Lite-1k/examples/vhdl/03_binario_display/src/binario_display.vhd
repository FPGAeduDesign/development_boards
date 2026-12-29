-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 03 · Binario a display: los DIP forman un número y se ve de 0 a F
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity binario_display is
    port (
        sw  : in  std_logic_vector(3 downto 0);    -- (0) = DIP 1, el bit de más peso
        seg : out std_logic_vector(7 downto 0);
        dig : out std_logic_vector(3 downto 0)     -- (3) = DIG4, el de la derecha
    );
end entity;

architecture estructural of binario_display is
    signal num : std_logic_vector(3 downto 0);
begin
    num <= sw(0) & sw(1) & sw(2) & sw(3);
    dig <= "1000";                                 -- solo el dígito de la derecha

    u_deco : entity work.deco7seg
        port map (num => num, seg => seg);
end architecture;
