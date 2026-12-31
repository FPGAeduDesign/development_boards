-- FPGAeduDesign · Kallpax Core-20k
-- 13 · ADC en OLED: SW1-SW8 habilitan los canales A0-A7 y se ven sus voltajes (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity adc_oled is
    generic (
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        MEDIO           : positive := CLK_HZ / 2_000_000;  -- SPI a 1 MHz
        CICLOS_ESPERA   : positive := CLK_HZ / 80;         -- 80 medidas por segundo: 10 por canal
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        sw                 : in    std_logic_vector(7 downto 0);  -- SW1 es el bit 0 (canal A0)
        led                : out   std_logic_vector(7 downto 0);  -- canales habilitados
        adc_sclk, adc_mosi : out   std_logic;
        adc_miso           : in    std_logic;
        adc_cs             : out   std_logic;
        oled_scl, oled_sda : inout std_logic
    );
end entity;

architecture estructural of adc_oled is
    type barras_t is array (0 to 7) of unsigned(5 downto 0);
    signal lecturas        : lecturas_t := (others => (others => '0'));  -- mV en BCD
    signal barras          : barras_t := (others => (others => '0'));    -- 0 a 63
    signal canal           : unsigned(2 downto 0) := "000";              -- el que se está midiendo
    signal activos, sw_1   : std_logic_vector(7 downto 0) := x"00";
    signal codigo, mv      : unsigned(11 downto 0);
    signal nuevo           : std_logic;
    signal bcd             : unsigned(15 downto 0);
    signal x               : unsigned(6 downto 0);
    signal pag             : unsigned(2 downto 0);
    signal px              : std_logic_vector(7 downto 0);
    signal linea_activa    : std_logic := '0';                  -- datos de la línea que se dibuja
    signal linea_bcd       : unsigned(15 downto 0) := (others => '0');
    signal linea_barra     : unsigned(5 downto 0) := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sw_1    <= sw;                             -- sincroniza los interruptores
            activos <= sw_1;
            if nuevo = '1' then                        -- recorre los 8 canales, uno tras otro
                barras(to_integer(canal))       <= codigo(11 downto 6);
                lecturas(to_integer(canal - 1)) <= bcd;  -- el BCD del canal anterior ya está listo
                canal <= canal + 1;
            end if;
        end if;
    end process;

    process (clk)                                      -- cada línea de la pantalla es un canal
    begin
        if rising_edge(clk) then
            linea_activa <= activos(to_integer(pag));
            linea_bcd    <= lecturas(to_integer(pag));
            linea_barra  <= barras(to_integer(pag));
        end if;
    end process;

    led <= activos;

    u_adc : entity work.mcp3208
        generic map (MEDIO => MEDIO, CICLOS_ESPERA => CICLOS_ESPERA)
        port map (clk => clk, canal => std_logic_vector(canal), codigo => codigo, mv => mv, nuevo => nuevo,
                  sclk => adc_sclk, mosi => adc_mosi, miso => adc_miso, cs_n => adc_cs);

    u_bcd : entity work.bin_bcd
        port map (clk => clk, empezar => nuevo, num => mv, bcd => bcd);

    u_pantalla : entity work.pantalla
        port map (clk => clk, x => x, pag => pag, activo => linea_activa,
                  bcd => linea_bcd, barra => linea_barra, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
end architecture;
