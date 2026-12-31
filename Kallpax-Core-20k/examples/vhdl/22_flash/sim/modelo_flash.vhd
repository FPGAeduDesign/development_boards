-- FPGAeduDesign · Kallpax Core-20k
-- 22 · Modelo de simulación: una Flash que responde a las cuatro órdenes
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity modelo_flash is
    port (cs_n, sclk, mosi : in std_logic; miso : out std_logic);
end entity;

architecture modelo of modelo_flash is
begin
    process (cs_n, sclk)
        variable entra : std_logic_vector(7 downto 0);
        variable sale  : std_logic_vector(7 downto 0) := x"FF";
        variable orden : std_logic_vector(7 downto 0);
        variable bits, n : natural := 0;
        -- Identificación EF 40 17, número único D1..D8 y datos A0..A7
        impure function respuesta return std_logic_vector is
        begin
            if orden = x"9F" and n >= 1 then
                case n is
                    when 1 => return x"EF";
                    when 2 => return x"40";
                    when others => return x"17";
                end case;
            elsif orden = x"4B" and n >= 5 then
                return std_logic_vector(to_unsigned(16#D1# + n - 5, 8));
            elsif orden = x"03" and n >= 4 + 20 then       -- antes, 20 bytes de relleno
                return std_logic_vector(to_unsigned(16#A0# + n - 24, 8));
            end if;
            return x"FF";
        end function;
    begin
        if cs_n = '1' then
            bits := 0;
            n := 0;
            miso <= 'Z';
        elsif rising_edge(sclk) then
            entra := entra(6 downto 0) & mosi;
            bits := bits + 1;
            if bits = 8 then
                if n = 0 then
                    orden := entra;
                    assert orden = x"AB" or orden = x"9F" or orden = x"4B" or orden = x"03"
                        report "orden no prevista (¿escribe en la Flash?)" severity failure;
                end if;
                bits := 0;
                n := n + 1;
                sale := respuesta;
            end if;
        elsif falling_edge(sclk) then
            miso <= sale(7 - bits);
        end if;
    end process;
end architecture;
