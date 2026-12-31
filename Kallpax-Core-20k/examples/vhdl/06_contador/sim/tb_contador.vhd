-- FPGAeduDesign · Kallpax Core-20k
-- 06 · Banco de pruebas: sube con acarreo, baja y vuelve a cero
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_contador is
end entity;

architecture sim of tb_contador is
    signal clk, rst, sw : std_logic := '0';
    signal scl, sda : std_logic := 'H';
    signal led : std_logic_vector(7 downto 0);
    signal fin : boolean := false;
begin
    clk <= not clk after 5 ns when not fin else '0';
    scl <= 'H';
    sda <= 'H';
    uut : entity work.contador
        generic map (CICLOS_CUENTA => 8, CUARTO => 4, CICLOS_ARRANQUE => 100)
        port map (clk => clk, rst => rst, sw => sw, oled_scl => scl, oled_sda => sda, led => led);
    process
    begin
        wait for 1 ns;                                 -- deja pasar el valor inicial
        for i in 1 to 12 loop wait on led; wait for 1 ns; end loop;
        assert led = x"12" report "tras 12 pasos: " & to_hstring(led) severity failure;
        sw <= '1';
        for i in 1 to 13 loop wait on led; wait for 1 ns; end loop;
        assert led = x"99" report "bajando desde cero debe dar 99: " & to_hstring(led) severity failure;
        rst <= '1';
        wait for 100 ns;
        assert led = x"00" report "S3 no puso a cero" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
