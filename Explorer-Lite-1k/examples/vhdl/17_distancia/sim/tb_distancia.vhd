-- Hace de sensor: responde a cada disparo con un eco de N centímetros
library ieee;
use ieee.std_logic_1164.all;

entity tb_distancia is
end entity;

architecture sim of tb_distancia is
    signal clk           : std_logic := '0';
    signal vcc, gnd      : std_logic;
    signal disparo, eco  : std_logic := '0';
    signal seg           : std_logic_vector(7 downto 0);
    signal dig           : std_logic_vector(3 downto 0);
    signal milimetros   : natural := 0;
begin
    clk <= not clk after 5 ns;

    dut : entity work.distancia
        generic map (CICLOS_DISPARO => 4, CICLOS_PERIODO => 12000, CICLOS_PASO => 10, CICLOS_REFRESCO => 20)
        port map (clk => clk, vcc => vcc, gnd => gnd, disparo => disparo, eco => eco, seg => seg, dig => dig);

    sensor : process
        type lista_t is array (natural range <>) of natural;
        constant DISTANCIAS : lista_t := (42, 42, 900, 42, 135, 135, 135);   -- 900: lectura suelta que se descarta
    begin
        for i in DISTANCIAS'range loop
            wait until falling_edge(disparo);
            wait for 200 ns;
            milimetros <= DISTANCIAS(i);
            eco <= '1'; wait for DISTANCIAS(i) * 100 ns;
            eco <= '0';
        end loop;
        wait for 1 us;
        report "Prueba terminada";
        wait;
    end process;
end architecture;
