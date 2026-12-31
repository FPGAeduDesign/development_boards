-- 12 · Banco de pruebas: la OLED simulada recibe la preparación y una imagen completa

library ieee;
use ieee.std_logic_1164.all;

entity tb_oled_texto is
end entity;

architecture sim of tb_oled_texto is
    signal clk      : std_logic := '0';
    signal scl, sda : std_logic;
    signal byte     : std_logic_vector(7 downto 0);
    signal n        : natural;
    signal fin      : boolean := false;
begin
    scl <= 'H'; sda <= 'H';                            -- resistencias de la placa

    uut : entity work.oled_texto
        generic map (CUARTO => 2, CICLOS_ARRANQUE => 10)
        port map (clk => clk, oled_scl => scl, oled_sda => sda);

    modelo : entity work.esclavo_i2c
        port map (scl => scl, sda => sda, byte => byte, recibidos => n);

    clk <= not clk after 5 ns when not fin;

    comprobar : process
    begin
        wait until n = 3;
        assert byte = x"AE" report "La OLED no recibe su preparación" severity failure;
        wait until n = 1026 for 5 ms;                  -- 0x78, 0x40 y 1024 bytes de imagen
        assert n = 1026 report "No llega la imagen completa" severity failure;
        assert byte = x"80" report "Falta la raya inferior" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
