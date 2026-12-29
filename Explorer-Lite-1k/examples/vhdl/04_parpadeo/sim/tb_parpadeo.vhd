-- 04 · Banco de pruebas: el LED cambia cada CICLOS_CAMBIO ciclos

library ieee;
use ieee.std_logic_1164.all;

entity tb_parpadeo is
end entity;

architecture sim of tb_parpadeo is
    signal clk : std_logic := '0';
    signal led : std_logic;
    signal fin : boolean := false;
begin
    uut : entity work.parpadeo
        generic map (CICLOS_CAMBIO => 5)   -- corto, solo para simular
        port map (clk => clk, led => led);

    clk <= not clk after 5 ns when not fin;

    comprobar : process
        variable antes : time;
    begin
        wait until led = '1';
        for i in 1 to 4 loop
            antes := now;
            wait on led;
            assert now - antes = 50 ns report "El LED no cambia a su tiempo" severity failure;
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
