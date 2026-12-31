-- FPGAeduDesign · Kallpax Core-20k
-- Datos de la placa: es lo único que cambia del código al usar otra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

package placa is
    type red_t is record                               -- lo que se lee del chip de red
        hallado : std_logic;
        dir     : std_logic_vector(7 downto 0);        -- su dirección en el bus MDIO
        id1, id2, estado, especial : std_logic_vector(15 downto 0);  -- registros 2, 3, 1 y 31
    end record;
    constant RED_VACIA : red_t := ('0', x"00", x"0000", x"0000", x"0000", x"0000");
    constant CLK_HZ : positive := 100_000_000;  -- reloj de la Kallpax Core-20k
end package;
