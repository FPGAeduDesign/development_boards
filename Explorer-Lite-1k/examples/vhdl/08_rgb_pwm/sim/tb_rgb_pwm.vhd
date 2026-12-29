-- 08 · Banco de pruebas: un solo color a la vez, en orden rojo, verde, azul, rojo

library ieee;
use ieee.std_logic_1164.all;

entity tb_rgb_pwm is
end entity;

architecture sim of tb_rgb_pwm is
    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal rgb : std_logic_vector(2 downto 0);
    signal fin : boolean := false;
begin
    uut : entity work.rgb_pwm
        generic map (CICLOS_NIVEL => 256)  -- corto, solo para simular
        port map (clk => clk, rst => rst, rgb => rgb);

    clk <= not clk after 5 ns when not fin;
    rst <= '0' after 20 ns;

    comprobar : process
        type colores is array (0 to 3) of std_logic_vector(2 downto 0);
        constant orden : colores := ("001", "010", "100", "001");
    begin
        for i in orden'range loop
            wait until rgb = orden(i) for 2 ms;
            assert rgb = orden(i) report "Falta el color " & integer'image(i) severity failure;
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;

    exclusivo : process (clk)
    begin
        if falling_edge(clk) then
            assert rgb = "000" or rgb = "001" or rgb = "010" or rgb = "100"
                report "Dos colores a la vez" severity failure;
        end if;
    end process;
end architecture;
