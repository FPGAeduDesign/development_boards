-- FPGAeduDesign · Kallpax Core-20k
-- 08 · Banco de pruebas: el PWM entrega el porcentaje pedido
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ola is
end entity;

architecture sim of tb_ola is
    signal cuenta, nivel : unsigned(7 downto 0) := x"00";
    signal salida : std_logic;
begin
    uut : entity work.pwm port map (cuenta => cuenta, nivel => nivel, salida => salida);
    process
        variable altos : natural;
        type n_t is array (0 to 3) of natural;
        constant N : n_t := (0, 1, 128, 255);
    begin
        for k in 0 to 3 loop
            nivel <= to_unsigned(N(k), 8);
            altos := 0;
            for c in 0 to 255 loop
                cuenta <= to_unsigned(c, 8);
                wait for 1 ns;
                if salida = '1' then altos := altos + 1; end if;
            end loop;
            assert altos = N(k) report "nivel " & integer'image(N(k)) & " dio " & integer'image(altos) severity failure;
        end loop;
        report "Prueba terminada";
        wait;
    end process;
end architecture;
