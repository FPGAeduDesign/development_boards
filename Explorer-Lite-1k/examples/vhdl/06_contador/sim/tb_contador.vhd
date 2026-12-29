-- 06 · Banco de pruebas: lee el display y comprueba la cuenta en ambos sentidos

library ieee;
use ieee.std_logic_1164.all;

entity tb_contador is
end entity;

architecture sim of tb_contador is
    signal clk : std_logic := '0';
    signal rst, dir : std_logic := '0';
    signal seg : std_logic_vector(7 downto 0);
    signal dig : std_logic_vector(3 downto 0);
    signal fin : boolean := false;

    type imagen is array (0 to 3) of std_logic_vector(7 downto 0);
    signal visto : imagen;  -- lo que muestra cada dígito, de DIG1 a DIG4
begin
    uut : entity work.contador
        generic map (CICLOS_CUENTA => 400, CICLOS_REFRESCO => 10)  -- solo para simular
        port map (clk => clk, rst => rst, dir => dir, seg => seg, dig => dig);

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
    begin
        wait for 12 * 4 us + 2 us;   -- 12 cuentas
        assert visto = (x"3F", x"3F", x"06", x"5B") report "Se esperaba 0012" severity failure;
        dir <= '1';
        wait for 13 * 4 us;          -- 13 hacia atrás
        assert visto = (x"6F", x"6F", x"6F", x"6F") report "Se esperaba 9999" severity failure;
        rst <= '1';
        wait for 1 us;
        assert visto = (x"3F", x"3F", x"3F", x"3F") report "Se esperaba 0000" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
