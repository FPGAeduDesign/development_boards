-- FPGAeduDesign · Kallpax Core-20k
-- Datos de la placa y de la red: es lo único que cambia del código al usar otra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package placa is
    constant CLK_HZ : positive := 50_000_000;          -- reloj que entrega el chip de red
    constant MI_MAC : std_logic_vector(47 downto 0) := x"024650474101";
    constant MI_IP  : std_logic_vector(31 downto 0) := x"C0A86432";  -- 192.168.100.50

    -- Paso del CRC de Ethernet con 2 bits (el menor primero)
    function crc32_2 (crc : std_logic_vector(31 downto 0); d : std_logic_vector(1 downto 0))
        return std_logic_vector;
end package;

package body placa is
    function crc32_2 (crc : std_logic_vector(31 downto 0); d : std_logic_vector(1 downto 0))
        return std_logic_vector is
        variable c : std_logic_vector(31 downto 0) := crc;
        variable b : std_logic;
    begin
        for i in 0 to 1 loop
            b := c(0) xor d(i);
            c := '0' & c(31 downto 1);
            if b = '1' then
                c := c xor x"EDB88320";
            end if;
        end loop;
        return c;
    end function;
end package body;
