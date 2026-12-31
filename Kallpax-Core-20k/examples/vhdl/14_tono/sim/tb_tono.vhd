-- 14 · Banco de pruebas: recibe el audio I2S y mide la nota La (440 Hz) con SW6

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_tono is
end entity;

architecture sim of tb_tono is
    signal clk                       : std_logic := '0';
    signal sw, led                   : std_logic_vector(7 downto 0) := x"00";
    signal bclk, lrclk, din, sd_mode : std_logic;
    signal fin                       : boolean := false;
begin
    uut : entity work.tono
        port map (clk => clk, sw => sw, bclk => bclk, lrclk => lrclk, din => din, sd_mode => sd_mode, led => led);

    clk <= not clk after 5 ns when not fin;

    comprobar : process
        variable dato       : signed(15 downto 0);
        variable antes      : integer := 0;
        variable t0, t1     : time := 0 ns;
        variable subidas    : natural := 0;
    begin
        wait for 1 us;
        assert sd_mode = '0' report "Sin interruptores el amplificador debe estar apagado" severity failure;
        sw <= x"20";
        while subidas < 3 loop
            wait until falling_edge(lrclk);            -- canal izquierdo
            wait until rising_edge(bclk);              -- el bit de retardo
            for i in 15 downto 0 loop
                wait until rising_edge(bclk);
                dato(i) := din;
            end loop;
            if antes < 0 and to_integer(dato) > 0 then
                assert to_integer(dato) = 1500 report "Amplitud incorrecta" severity failure;
                subidas := subidas + 1;
                if subidas = 1 then t0 := now; end if;
                t1 := now;
            end if;
            antes := to_integer(dato);
        end loop;
        assert abs((t1 - t0) / 2 - 2272 us) < 30 us report "La nota no es de 440 Hz" severity failure;
        assert sd_mode = '1' and led = x"20" report "SD_MODE o LEDs" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
