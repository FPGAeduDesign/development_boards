-- 16 · Banco de pruebas: la "PC" envía la tecla 6 (La); suena, llega el audio y se apaga

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity tb_uart_teclas is
end entity;

architecture sim of tb_uart_teclas is
    constant BIT_T : time := 10 ns * (CLK_HZ / 115_200);
    signal clk                      : std_logic := '0';
    signal rx                       : std_logic := '1';
    signal tx, bclk, lrclk, din, sd : std_logic;
    signal led                      : std_logic_vector(7 downto 0);
    signal fin                      : boolean := false;
    signal con_sonido               : natural := 0;
begin
    uut : entity work.uart_teclas
        generic map (CICLOS_NOTA => 100_000)           -- 1 ms, solo para simular
        port map (clk => clk, rx => rx, tx => tx, bclk => bclk, lrclk => lrclk, din => din,
                  sd_mode => sd, led => led);

    clk <= not clk after 5 ns when not fin;

    pc : process                                       -- recibe el audio como lo haría la PC
        variable byte : std_logic_vector(7 downto 0);
    begin
        wait until falling_edge(tx);
        wait for BIT_T * 1.5;
        for b in 0 to 7 loop
            byte(b) := tx;
            wait for BIT_T;
        end loop;
        assert byte = x"80" or byte = x"97" or byte = x"69" report "Muestra de audio incorrecta" severity failure;
        if byte /= x"80" then
            con_sonido <= con_sonido + 1;
        end if;
    end process;

    comprobar : process
        constant TECLA : std_logic_vector(7 downto 0) := x"36";
    begin
        wait for BIT_T;
        assert sd = '0' report "El amplificador debe empezar apagado" severity failure;
        rx <= '0'; wait for BIT_T;
        for b in 0 to 7 loop
            rx <= TECLA(b); wait for BIT_T;
        end loop;
        rx <= '1'; wait for BIT_T;
        assert sd = '1' and led = x"20" report "La nota 6 no suena" severity failure;
        wait for 1.1 ms;
        assert sd = '0' and led = x"00" report "La nota no se apaga" severity failure;
        assert con_sonido > 4 report "El audio no llega a la PC" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
