-- 10 · Banco de pruebas: recibe la línea serie como lo haría la PC

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity tb_uart_tx is
end entity;

architecture sim of tb_uart_tx is
    constant PERIODO : time := 1 sec / CLK_HZ;
    constant BIT_T   : time := PERIODO * (CLK_HZ / 115_200);
    signal clk : std_logic := '0';
    signal tx  : std_logic;
    signal fin : boolean := false;
begin
    uut : entity work.uart_tx
        generic map (CICLOS_SEG => 100)   -- sin esperar un segundo
        port map (clk => clk, tx => tx);

    clk <= not clk after PERIODO / 2 when not fin;

    recibir : process
        constant ESPERADO : string := "Hola desde la Explorer Edge-9k" & CR & LF;
        variable byte : std_logic_vector(7 downto 0);
    begin
        for i in ESPERADO'range loop
            wait until falling_edge(tx);             -- bit de inicio
            wait for BIT_T * 1.5;
            for b in 0 to 7 loop
                byte(b) := tx;
                wait for BIT_T;
            end loop;
            assert tx = '1' and to_integer(unsigned(byte)) = character'pos(ESPERADO(i))
                report "Falla el carácter " & integer'image(i) severity failure;
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
