-- 01 · Banco de pruebas: recorre las 16 combinaciones de los interruptores

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_interruptores is
end entity;

architecture sim of tb_interruptores is
    signal sw, led : std_logic_vector(3 downto 0);
begin
    uut : entity work.interruptores port map (sw => sw, led => led);

    estimulos : process
    begin
        for i in 0 to 15 loop
            sw <= std_logic_vector(to_unsigned(i, 4));
            wait for 10 ns;
            assert led = sw report "Los LEDs no siguen a los interruptores" severity error;
        end loop;
        report "Prueba terminada";
        wait;
    end process;
end architecture;
