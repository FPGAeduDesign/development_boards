-- Comprueba que se envían bytes por I2C
library ieee;
use ieee.std_logic_1164.all;

entity tb_hola_oled is
end entity;

architecture sim of tb_hola_oled is
    signal scl_ver, sda_ver : std_logic;          -- las líneas como '0' o '1', para las ondas
    signal clk      : std_logic := '0';
    signal scl, sda : std_logic;
begin
    clk <= not clk after 5 ns;
    scl <= 'H';
    sda <= 'H';
    scl_ver <= to_x01(scl);
    sda_ver <= to_x01(sda);

    dut : entity work.hola_oled
        generic map (CUARTO => 2, CICLOS_ARRANQUE => 10, CICLOS_SEGUNDO => 1000)
        port map (clk => clk, scl => scl, sda => sda);

    prueba : process
        variable pulsos : natural := 0;
    begin
        for i in 1 to 2000 loop
            wait until scl'event and to_x01(scl) = '1';
            pulsos := pulsos + 1;
        end loop;
        report "Prueba terminada: " & integer'image(pulsos) & " pulsos de SCL";
        wait;
    end process;
end architecture;
