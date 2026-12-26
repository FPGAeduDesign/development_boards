-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 12 · ADC en OLED: el voltaje de A0 en la pantalla y en el display (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity adc_oled is
    generic (
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ESPERA   : positive := CLK_HZ / 10;         -- 10 medidas por segundo
        CICLOS_ARRANQUE : positive := CLK_HZ / 10;
        CICLOS_REFRESCO : positive := CLK_HZ / 1000
    );
    port (
        clk                : in    std_logic;
        adc_scl, adc_sda   : inout std_logic;
        oled_scl, oled_sda : inout std_logic;
        seg                : out   std_logic_vector(7 downto 0);
        dig                : out   std_logic_vector(3 downto 0)
    );
end entity;

architecture estructural of adc_oled is
    signal um, ce, de, un : natural range 0 to 9;
    signal mv     : unsigned(11 downto 0);
    signal nuevo  : std_logic;
    signal bcd    : unsigned(15 downto 0);
    signal x      : unsigned(6 downto 0);
    signal pag    : unsigned(2 downto 0);
    signal px     : std_logic_vector(7 downto 0);
    signal numero : std_logic_vector(7 downto 0);
    signal turno  : std_logic_vector(3 downto 0);
begin
    um <= to_integer(bcd(15 downto 12));
    ce <= to_integer(bcd(11 downto 8));
    de <= to_integer(bcd(7 downto 4));
    un <= to_integer(bcd(3 downto 0));

    u_adc : entity work.ads1115
        generic map (CUARTO => CUARTO, CICLOS_ESPERA => CICLOS_ESPERA)
        port map (clk => clk, mv => mv, nuevo => nuevo, scl => adc_scl, sda => adc_sda);

    u_bcd : entity work.bin_bcd
        port map (clk => clk, empezar => nuevo, num => mv, bcd => bcd);

    u_pantalla : entity work.pantalla
        generic map (FILAS => OLED_FILAS)
        port map (x => x, pag => pag, bcd => bcd, mv => mv, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE, FILAS => OLED_FILAS)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, um => um, ce => ce, de => de, un => un,
                  seg => numero, dig => turno);

    seg <= (numero(7) or turno(0)) & numero(6 downto 0);   -- punto tras los voltios: 1.650
    dig <= turno;
end architecture;
