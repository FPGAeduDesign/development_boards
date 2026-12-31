-- 05 · Banco de pruebas: comprueba los dos sentidos del llenado

library ieee;
use ieee.std_logic_1164.all;

entity tb_barrido is
end entity;

architecture sim of tb_barrido is
    signal clk : std_logic := '0';
    signal led : std_logic_vector(7 downto 0);
    signal fin : boolean := false;
begin
    uut : entity work.barrido
        generic map (CICLOS_PASO => 4)   -- corto, solo para simular
        port map (clk => clk, led => led);

    clk <= not clk after 5 ns when not fin;

    comprobar : process
        type secuencia is array (natural range <>) of std_logic_vector(7 downto 0);
        constant esperado : secuencia := (
            x"01", x"03", x"07", x"0F", x"1F", x"3F", x"7F", x"FF", x"00",
            x"80", x"C0", x"E0", x"F0", x"F8", x"FC", x"FE", x"FF", x"00", x"01");
    begin
        wait for 1 ns;  -- deja pasar el valor inicial (apagados)
        for i in esperado'range loop
            wait on led;
            assert led = esperado(i) report "Secuencia incorrecta en el paso " & integer'image(i) severity failure;
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
