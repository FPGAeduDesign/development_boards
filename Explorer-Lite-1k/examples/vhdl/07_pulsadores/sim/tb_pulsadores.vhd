-- 07 · Banco de pruebas: pulsaciones con rebote, resta y borrado

library ieee;
use ieee.std_logic_1164.all;

entity tb_pulsadores is
end entity;

architecture sim of tb_pulsadores is
    signal clk : std_logic := '0';
    signal inc, dec : std_logic := '0';
    signal seg : std_logic_vector(7 downto 0);
    signal dig : std_logic_vector(3 downto 0);
    signal fin : boolean := false;

    type imagen is array (0 to 3) of std_logic_vector(7 downto 0);
    signal visto : imagen;  -- de DIG1 a DIG4
begin
    uut : entity work.pulsadores
        generic map (CICLOS_ESTABLE => 20, CICLOS_REFRESCO => 5)  -- solo para simular
        port map (clk => clk, inc => inc, dec => dec, seg => seg, dig => dig);

    clk <= not clk after 5 ns when not fin;

    mirar : process (clk)
    begin
        if falling_edge(clk) then
            for i in 0 to 3 loop
                if dig(i) = '1' then
                    visto(i) <= seg;
                end if;
            end loop;
        end if;
    end process;

    comprobar : process
        procedure pulsar (signal b : out std_logic) is
        begin
            for i in 1 to 4 loop                     -- rebotes
                b <= '1'; wait for 30 ns;
                b <= '0'; wait for 30 ns;
            end loop;
            b <= '1'; wait for 500 ns;
            b <= '0'; wait for 500 ns;
        end procedure;
    begin
        pulsar(inc); pulsar(inc); pulsar(inc);
        assert visto = (x"3F", x"3F", x"3F", x"4F") report "Se esperaba 0003" severity failure;
        pulsar(dec);
        assert visto = (x"3F", x"3F", x"3F", x"5B") report "Se esperaba 0002" severity failure;
        pulsar(dec); pulsar(dec); pulsar(dec);
        assert visto = (x"6F", x"6F", x"6F", x"6F") report "Se esperaba 9999" severity failure;
        inc <= '1'; dec <= '1';
        wait for 1 us;
        assert visto = (x"3F", x"3F", x"3F", x"3F") report "Se esperaba 0000" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
