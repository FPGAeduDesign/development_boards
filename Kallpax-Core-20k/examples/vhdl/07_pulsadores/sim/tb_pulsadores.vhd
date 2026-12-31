-- 07 · Banco de pruebas: pulsaciones con rebote, resta, desborde y reset

library ieee;
use ieee.std_logic_1164.all;

entity tb_pulsadores is
end entity;

architecture sim of tb_pulsadores is
    signal clk      : std_logic := '0';
    signal inc, dec : std_logic := '0';
    signal rst      : std_logic := '0';
    signal led      : std_logic_vector(7 downto 0);
    signal fin      : boolean := false;
begin
    uut : entity work.pulsadores
        generic map (CICLOS_ESTABLE => 20)          -- solo para simular
        port map (clk => clk, inc => inc, dec => dec, rst => rst, led => led);

    clk <= not clk after 5 ns when not fin;

    comprobar : process
        procedure pulsar (signal b : out std_logic) is
        begin
            for i in 1 to 4 loop                    -- rebotes
                b <= '1'; wait for 30 ns;
                b <= '0'; wait for 30 ns;
            end loop;
            b <= '1'; wait for 500 ns;
            b <= '0'; wait for 500 ns;
        end procedure;
    begin
        pulsar(inc); pulsar(inc); pulsar(inc);
        assert led = x"03" report "Se esperaba 3" severity failure;
        pulsar(dec);
        assert led = x"02" report "Se esperaba 2" severity failure;
        pulsar(dec); pulsar(dec); pulsar(dec);
        assert led = x"FF" report "Se esperaba 255" severity failure;
        rst <= '1';
        wait for 100 ns;
        assert led = x"00" report "Se esperaba 0" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
