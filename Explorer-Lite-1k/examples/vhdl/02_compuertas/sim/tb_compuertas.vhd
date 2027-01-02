-- 02 · Banco de pruebas: las cuatro filas de la tabla de verdad

library ieee;
use ieee.std_logic_1164.all;

entity tb_compuertas is
end entity;

architecture sim of tb_compuertas is
    signal a, b : std_logic := '0';
    signal led  : std_logic_vector(3 downto 0);
begin
    uut : entity work.compuertas port map (a => a, b => b, led => led);

    comprobar : process
        type tabla is array (0 to 3) of std_logic_vector(3 downto 0);
        type pares is array (0 to 3) of std_logic_vector(1 downto 0);
        -- orden de los bits: LED7 .. LED4
        constant esperado : tabla := ("1000", "1110", "1110", "0011");
        constant entradas : pares := ("00", "01", "10", "11");  -- b a
    begin
        for i in 0 to 3 loop
            a <= entradas(i)(0);
            b <= entradas(i)(1);
            wait for 10 ns;
            assert led = esperado(i) report "Falla la fila " & integer'image(i) severity failure;
        end loop;
        a <= '0';  -- vuelve a la primera fila: así la última también se ve en las ondas
        b <= '0';
        wait for 10 ns;
        report "Prueba terminada";
        wait;
    end process;
end architecture;
