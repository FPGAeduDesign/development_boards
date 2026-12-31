-- 11 · Banco de pruebas: la "PC" escribe 5 caracteres; deben volver y el último queda en los LEDs

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity tb_uart_rx is
end entity;

architecture sim of tb_uart_rx is
    constant PERIODO : time := 1 sec / CLK_HZ;
    constant BIT_T   : time := PERIODO * (CLK_HZ / 115_200);
    signal clk : std_logic := '0';
    signal rx  : std_logic := '1';
    signal tx  : std_logic;
    signal led : std_logic_vector(7 downto 0);
    signal fin : boolean := false;
    signal ecos : natural := 0;
begin
    uut : entity work.uart_rx
        port map (clk => clk, rx => rx, tx => tx, led => led);

    clk <= not clk after PERIODO / 2 when not fin;

    contar_eco : process
    begin
        wait until falling_edge(tx);
        ecos <= ecos + 1;
        wait for BIT_T * 9.5;
    end process;

    escribir : process
        constant TECLAS : string := "20x26";
        variable byte : std_logic_vector(7 downto 0);
    begin
        wait for BIT_T;
        for i in TECLAS'range loop
            byte := std_logic_vector(to_unsigned(character'pos(TECLAS(i)), 8));
            rx <= '0'; wait for BIT_T;
            for b in 0 to 7 loop
                rx <= byte(b); wait for BIT_T;
            end loop;
            rx <= '1'; wait for BIT_T;
        end loop;
        wait for BIT_T * 12;
        assert led = x"36" report "Se esperaba el caracter '6'" severity failure;
        assert ecos = 5 report "Faltan ecos" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
