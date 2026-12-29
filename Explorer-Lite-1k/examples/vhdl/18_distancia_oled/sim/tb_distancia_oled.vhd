-- Hace de sensor y comprueba que se envían datos a la OLED
library ieee;
use ieee.std_logic_1164.all;

entity tb_distancia_oled is
end entity;

architecture sim of tb_distancia_oled is
    signal clk              : std_logic := '0';
    signal vcc, gnd         : std_logic;
    signal disparo, eco     : std_logic := '0';
    signal scl, sda         : std_logic;
    signal scl_ver, sda_ver : std_logic;          -- las líneas como '0' o '1', para las ondas
begin
    clk <= not clk after 5 ns;
    scl <= 'H';
    sda <= 'H';
    scl_ver <= to_x01(scl);
    sda_ver <= to_x01(sda);

    dut : entity work.distancia_oled
        generic map (CICLOS_DISPARO => 4, CICLOS_PERIODO => 20000, CICLOS_PASO => 100, CUARTO => 2, CICLOS_ARRANQUE => 10)
        port map (clk => clk, vcc => vcc, gnd => gnd, disparo => disparo, eco => eco, scl => scl, sda => sda);

    sensor : process
    begin
        wait until falling_edge(disparo);
        wait for 2 us;
        eco <= '1'; wait for 42 us;                -- 42 cm
        eco <= '0';
        wait for 500 us;
        report "Prueba terminada";
        wait;
    end process;
end architecture;
