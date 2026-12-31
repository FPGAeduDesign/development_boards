-- 29 · Banco de pruebas: imita al PCM1808 y revisa los LEDs, el parlante y lo que llega a la PC

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_vumetro is
end entity;

architecture sim of tb_vumetro is
    signal clk                         : std_logic := '0';
    signal scki, bck, lrck, dout, tx   : std_logic := '0';
    signal sw                          : std_logic_vector(2 downto 0) := "000";
    signal bclk, lrclk, din, sd_mode   : std_logic;
    signal led                         : std_logic_vector(7 downto 0);
    signal izq, der                    : signed(23 downto 0) := (others => '0');
    signal fin                         : boolean := false;
begin
    uut : entity work.vumetro
        port map (clk => clk, scki => scki, bck => bck, lrck => lrck, dout => dout, sw => sw,
                  bclk => bclk, lrclk => lrclk, din => din, sd_mode => sd_mode, tx => tx, led => led);

    clk <= not clk after 5 ns when not fin;

    conversor : process                                -- 24 bits por canal, un pulso después de LRCK
        variable dato  : signed(23 downto 0);
        variable antes : std_logic := '1';
        variable n     : natural := 31;
    begin
        wait until falling_edge(bck);
        wait for 40 ns;
        if lrck /= antes then
            antes := lrck;
            n     := 0;
            dato  := izq when lrck = '0' else der;
        elsif n < 31 then
            n := n + 1;
        end if;
        dout <= '0';
        if n >= 1 and n <= 24 then
            dout <= dato(24 - n);
        end if;
    end process;

    comprobar : process
        variable t0    : time;
        variable dato  : std_logic_vector(7 downto 0);
        variable sonido : signed(15 downto 0);
        procedure recibir is
        begin
            loop                                       -- espera la pausa entre dos bytes
                if tx = '0' then
                    wait until tx = '1';
                end if;
                wait until tx = '0' for 30 us;
                exit when tx = '1';
            end loop;
            wait until falling_edge(tx);
            wait for 13020 ns;                         -- bit y medio a 115 200 baudios
            for i in 0 to 7 loop
                dato(i) := tx;
                wait for 8680 ns;
            end loop;
        end procedure;
    begin
        wait until rising_edge(scki);
        t0 := now;
        wait until rising_edge(scki);
        assert now - t0 = 80 ns report "SCKI no es 12,5 MHz" severity failure;
        wait until rising_edge(lrck);
        t0 := now;
        wait until rising_edge(lrck);
        assert now - t0 = 20480 ns report "LRCK no es 48,8 kHz" severity failure;

        wait for 30 us;
        assert led = x"00" report "En silencio no debe encender ningún LED" severity failure;

        izq <= to_signed(6000 * 256, 24);              -- promedio 5000: hasta 4096, seis LEDs
        der <= to_signed(4000 * 256, 24);
        wait for 300 us;
        assert led = x"3F" report "Con 5000 deben encender 6 LEDs" severity failure;
        recibir;
        assert dato = x"BA" report "Dato positivo equivocado en la UART" severity failure;

        assert sd_mode = '0' report "Con SW1 abajo el parlante debe estar apagado" severity failure;
        sw <= "011";                                   -- encendido y volumen x 2
        wait until rising_edge(lrclk);
        wait until falling_edge(lrclk);
        wait until rising_edge(bclk);                  -- el bit de retardo
        for i in 15 downto 0 loop
            wait until rising_edge(bclk);
            sonido(i) := din;
        end loop;
        assert sd_mode = '1' and sonido = 8000 report "El volumen debe recortar en 8000" severity failure;

        izq <= to_signed(-20000 * 256, 24);
        der <= to_signed(-20000 * 256, 24);
        wait for 300 us;
        assert led = x"FF" report "Con -20000 deben encender los 8 LEDs" severity failure;
        recibir;
        assert dato = x"22" report "Dato negativo equivocado en la UART" severity failure;

        izq <= (others => '0');
        der <= (others => '0');
        wait for 300 us;
        recibir;
        assert dato = x"80" report "El silencio debe llegar como 128" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
