-- 22 · Banco de pruebas: hay una OLED en 0x3C y un ADC en 0x48; se lee lo que llega a la PC

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_escaner is
end entity;

architecture sim of tb_escaner is
    constant PERIODO    : time := 10 ns;
    constant CICLOS_BIT : positive := 4;

    signal clk                : std_logic := '0';
    signal adc_scl, adc_sda   : std_logic;
    signal oled_scl, oled_sda : std_logic;
    signal tx                 : std_logic;
    signal seg                : std_logic_vector(7 downto 0);
    signal dig                : std_logic_vector(3 downto 0);
    signal fin                : boolean := false;
begin
    adc_scl <= 'H'; adc_sda <= 'H'; oled_scl <= 'H'; oled_sda <= 'H';   -- resistencias de la placa

    uut : entity work.escaner
        generic map (CUARTO => 2, CICLOS_BIT => CICLOS_BIT, CICLOS_PAUSA => 200, CICLOS_REFRESCO => 5)
        port map (clk => clk, oled_scl => oled_scl, oled_sda => oled_sda,
                  adc_scl => adc_scl, adc_sda => adc_sda, tx => tx, seg => seg, dig => dig);

    oled : entity work.esclavo_i2c
        generic map (DIRECCION => 16#3C#)
        port map (scl => oled_scl, sda => oled_sda);

    adc : entity work.esclavo_i2c
        generic map (DIRECCION => 16#48#)
        port map (scl => adc_scl, sda => adc_sda);

    clk <= not clk after PERIODO / 2 when not fin;

    leer : process
        constant BIT_T : time := CICLOS_BIT * PERIODO;
        variable byte  : std_logic_vector(7 downto 0);
        variable texto : string(1 to 34);
        procedure linea (esperado : string) is
        begin
            for i in texto'range loop
                wait until falling_edge(tx);
                wait for BIT_T + BIT_T / 2;
                for b in 0 to 7 loop
                    byte(b) := tx;
                    wait for BIT_T;
                end loop;
                texto(i) := character'val(to_integer(unsigned(byte)));
            end loop;
            report texto(1 to 32);
            assert texto(1 to esperado'length) = esperado
                report "Se esperaba: " & esperado severity failure;
        end procedure;
    begin
        linea("Header OLED");
        linea("  0x3C  OLED SSD1306");
        linea("Bus del ADC");
        linea("  0x48  ADC ADS1115");
        wait until seg = x"E6" or (dig = "0001" and seg = x"86") for 100 us;
        assert dig = "0001" and seg = x"86" report "El display no muestra el bus 1" severity failure;
        wait until dig = "1000";
        assert seg = x"39" report "El display no muestra la C de 3C" severity failure;
        for i in 1 to 20_000 loop                     -- abarca varias búsquedas más
            wait until falling_edge(clk);
            assert seg /= x"40" report "Parpadeo: el display vuelve a los guiones" severity failure;
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
