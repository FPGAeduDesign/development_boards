-- 13 · Banco de pruebas: un MCP3208 simulado da un voltaje distinto en cada canal

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity tb_adc_oled is
end entity;

architecture sim of tb_adc_oled is
    signal clk                    : std_logic := '0';
    signal sw, led                : std_logic_vector(7 downto 0) := x"A5";
    signal sclk, mosi, miso, cs_n : std_logic;
    signal scl, sda               : std_logic;
    signal n                      : natural;
    signal fin                    : boolean := false;
begin
    scl <= 'H'; sda <= 'H';

    uut : entity work.adc_oled
        generic map (CUARTO => 2, MEDIO => 4, CICLOS_ESPERA => 3000, CICLOS_ARRANQUE => 10)
        port map (clk => clk, sw => sw, led => led, adc_sclk => sclk, adc_mosi => mosi, adc_miso => miso,
                  adc_cs => cs_n, oled_scl => scl, oled_sda => sda);

    pantalla : entity work.esclavo_i2c
        port map (scl => scl, sda => sda, byte => open, recibidos => n);

    clk <= not clk after 5 ns when not fin;

    adc : process
        variable orden  : std_logic_vector(4 downto 0);
        variable codigo : std_logic_vector(11 downto 0);
    begin
        miso <= '0';
        wait until falling_edge(cs_n);
        for i in 0 to 4 loop                           -- la orden entra al subir SCLK
            wait until rising_edge(sclk);
            orden(4 - i) := mosi;
        end loop;
        assert orden(4 downto 3) = "11" report "Orden al ADC incorrecta" severity failure;
        codigo := orden(2 downto 0) & "100000000";     -- canal x 512 + 256
        wait until falling_edge(sclk);                 -- fin de la orden
        wait until falling_edge(sclk);                 -- muestreo: ahora sale el bit nulo
        for i in 11 downto 0 loop
            wait until falling_edge(sclk);
            miso <= codigo(i);
        end loop;
        wait until rising_edge(cs_n);
    end process;

    comprobar : process
        constant ESPERADO : lecturas_t := (x"0206", x"0618", x"1031", x"1443", x"1856", x"2268", x"2681", x"3093");
    begin
        wait for 600 us;                               -- más de dos vueltas por los 8 canales
        for i in ESPERADO'range loop
            assert << signal uut.lecturas : lecturas_t >>(i) = ESPERADO(i)
                report "Lectura incorrecta en el canal " & integer'image(i) severity failure;
        end loop;
        assert led = x"A5" report "Los LEDs no muestran los canales habilitados" severity failure;
        assert n > 0 report "La OLED no recibe nada" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
