-- FPGAeduDesign · Kallpax Core-20k
-- Datos de la placa: es lo único que cambia del código al usar otra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

package placa is
    type sector_t is record                            -- lo que se muestra del sector 0
        alta   : std_logic;                            -- '1': SDHC/SDXC
        tipo   : std_logic_vector(7 downto 0);         -- tipo de la primera partición
        inicio : std_logic_vector(31 downto 0);        -- su primer sector
        firma  : std_logic_vector(15 downto 0);        -- 55AA si el sector es válido
    end record;
    constant SECTOR_VACIO : sector_t := ('0', x"00", x"00000000", x"0000");
    constant CLK_HZ : positive := 100_000_000;  -- reloj de la Kallpax Core-20k
end package;
