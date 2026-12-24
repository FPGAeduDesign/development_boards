-- 13 · Banco de pruebas: una Flash simulada contesta EF 40 16 y los bytes A5 5A 12 34

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_flash_spi is
end entity;

architecture sim of tb_flash_spi is
    signal clk                      : std_logic := '0';
    signal sw                       : std_logic_vector(1 downto 0) := "00";
    signal cs, sck, mosi            : std_logic;
    signal miso                     : std_logic := '0';
    signal seg                      : std_logic_vector(7 downto 0);
    signal dig                      : std_logic_vector(3 downto 0);
    signal fin                      : boolean := false;

    type imagen is array (0 to 3) of std_logic_vector(7 downto 0);
    signal visto : imagen;
begin
    uut : entity work.flash_spi
        generic map (CICLOS_PAUSA => 20, CICLOS_REFRESCO => 5)
        port map (clk => clk, sw => sw, flash_cs => cs, flash_clk => sck, flash_mosi => mosi,
                  flash_miso => miso, seg => seg, dig => dig);

    clk <= not clk after 5 ns when not fin;

    memoria : process
        variable orden : std_logic_vector(7 downto 0);
        variable sale  : std_logic_vector(31 downto 0);
    begin
        wait until falling_edge(cs);
        for i in 7 downto 0 loop
            wait until rising_edge(sck);
            orden(i) := mosi;
        end loop;
        if orden = x"9F" then
            sale := x"EF401600";
        else
            assert orden = x"03" report "Orden desconocida: la Flash solo debe leerse" severity failure;
            sale := x"A55A1234";
            for i in 1 to 24 loop wait until rising_edge(sck); end loop;   -- dirección
        end if;
        for i in 31 downto 0 loop
            wait until falling_edge(sck) or cs = '1';
            exit when cs = '1';
            miso <= sale(i);
        end loop;
    end process;

    mirar : process (clk)
    begin
        if falling_edge(clk) then
            for i in 0 to 3 loop
                if dig(i) = '1' then visto(i) <= seg; end if;
            end loop;
        end if;
    end process;

    comprobar : process
    begin
        wait for 20 us;
        assert visto = (x"79", x"71", x"66", x"3F") report "Se esperaba EF40" severity failure;
        sw <= "10"; wait for 1 us;
        assert visto = (x"3F", x"3F", x"06", x"7D") report "Se esperaba 0016" severity failure;
        sw <= "01"; wait for 1 us;
        assert visto = (x"77", x"6D", x"6D", x"77") report "Se esperaba A55A" severity failure;
        sw <= "11"; wait for 1 us;
        assert visto = (x"06", x"5B", x"4F", x"66") report "Se esperaba 1234" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
