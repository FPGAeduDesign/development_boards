-- FPGAeduDesign · Kallpax Core-20k
-- 09 · Banco de pruebas: el ciclo completo y el pedido del peatón
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity tb_semaforo is
end entity;

architecture sim of tb_semaforo is
    signal clk, btn : std_logic := '0';
    signal scl, sda : std_logic := 'H';
    signal led : std_logic_vector(7 downto 0);
    signal fin : boolean := false;
begin
    clk <= not clk after 5 ns when not fin else '0';
    scl <= 'H';
    sda <= 'H';
    uut : entity work.semaforo
        generic map (CICLOS_SEG => 20, CUARTO => 4, CICLOS_ARRANQUE => 100)
        port map (clk => clk, btn => btn, oled_scl => scl, oled_sda => sda, led => led);
    process
    begin
        wait for 1 ns;
        assert led = "01000100" report "debe empezar en verde" severity failure;
        wait on led;
        assert led = "01000010" report "tras el verde, amarillo" severity failure;
        wait on led;
        assert led = "10000001" report "tras el amarillo, rojo y cruce" severity failure;
        wait on led;
        assert led = "01000100" report "tras el rojo, verde" severity failure;
        btn <= '1';
        wait for 450 ns;                               -- con el pedido, el verde dura 2 s y no 5
        assert led = "01000010" report "el peatón no acortó el verde: " & to_string(led) severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
