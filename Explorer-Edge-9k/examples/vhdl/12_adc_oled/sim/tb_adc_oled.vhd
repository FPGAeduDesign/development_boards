-- 12 · Banco de pruebas: el ADC simulado entrega 1,650 V y se revisan display y OLED

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity tb_adc_oled is
end entity;

architecture sim of tb_adc_oled is
    signal clk                : std_logic := '0';
    signal adc_scl, adc_sda   : std_logic;
    signal oled_scl, oled_sda : std_logic;
    signal seg                : std_logic_vector(7 downto 0);
    signal dig                : std_logic_vector(3 downto 0);
    signal byte               : std_logic_vector(7 downto 0);
    signal n                  : natural;
    signal fin                : boolean := false;

    type imagen is array (0 to 3) of std_logic_vector(7 downto 0);
    signal visto : imagen;
begin
    adc_scl <= 'H'; adc_sda <= 'H'; oled_scl <= 'H'; oled_sda <= 'H';   -- resistencias de la placa

    uut : entity work.adc_oled
        generic map (CUARTO => 2, CICLOS_ESPERA => 100, CICLOS_ARRANQUE => 10, CICLOS_REFRESCO => 5)
        port map (clk => clk, adc_scl => adc_scl, adc_sda => adc_sda,
                  oled_scl => oled_scl, oled_sda => oled_sda, seg => seg, dig => dig);

    adc : entity work.esclavo_i2c
        generic map (RESPUESTA => x"3390")                              -- 13200 = 1650 mV
        port map (scl => adc_scl, sda => adc_sda, byte => open, recibidos => open);

    pantalla : entity work.esclavo_i2c
        port map (scl => oled_scl, sda => oled_sda, byte => byte, recibidos => n);

    clk <= not clk after 5 ns when not fin;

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
        wait until n = 3;
        assert byte = x"AE" report "La OLED no recibe su preparación" severity failure;
        wait until n = 16 * OLED_FILAS + 2 for 5 ms;                    -- 0x78, 0x40 y la imagen
        assert n = 16 * OLED_FILAS + 2 report "No llega la imagen completa" severity failure;
        -- 1.650: el primer dígito lleva punto
        assert visto = (x"86", x"7D", x"6D", x"3F") report "Se esperaba 1.650" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
