-- 11 · Banco de pruebas: la "PC" escribe 2, 0, x, 2, 6 y el display debe mostrar 2026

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
    signal seg : std_logic_vector(7 downto 0);
    signal dig : std_logic_vector(3 downto 0);
    signal fin : boolean := false;
    signal ecos : natural := 0;

    type imagen is array (0 to 3) of std_logic_vector(7 downto 0);
    signal visto : imagen;  -- de DIG1 a DIG4
begin
    uut : entity work.uart_rx
        generic map (CICLOS_REFRESCO => 5)
        port map (clk => clk, rx => rx, tx => tx, seg => seg, dig => dig);

    clk <= not clk after PERIODO / 2 when not fin;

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
        assert visto = (x"5B", x"3F", x"5B", x"7D") report "Se esperaba 2026" severity failure;
        assert ecos = 5 report "Faltan ecos" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
