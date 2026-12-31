-- FPGAeduDesign · Kallpax Core-20k
-- 18 · microSD: lee el primer sector de la tarjeta y lo resume en la OLED (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity microsd is
    generic (
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        MEDIO           : positive := CLK_HZ / 500_000;    -- SPI a 250 kHz
        ARRANQUE        : positive := CLK_HZ / 10;
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        s1                 : in    std_logic;              -- repetir la lectura
        sd_cs, sd_clk      : out   std_logic;
        sd_mosi            : out   std_logic;
        sd_miso            : in    std_logic;
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0)  -- LD1: leída bien; LD8: error
    );
end entity;

architecture estructural of microsd is
    signal sinc   : std_logic_vector(1 downto 0) := "00";
    signal datos  : sector_t;
    signal estado : natural range 0 to 7;
    signal x      : unsigned(6 downto 0);
    signal pag    : unsigned(2 downto 0);
    signal px     : std_logic_vector(7 downto 0);
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sinc <= sinc(0) & s1;
            led  <= (others => '0');
            if estado = 1 then led(0) <= '1'; end if;
            if estado > 1 then led(7) <= '1'; end if;
        end if;
    end process;

    u_sd : entity work.sd
        generic map (MEDIO => MEDIO, ARRANQUE => ARRANQUE)
        port map (clk => clk, reinicia => sinc(1), cs_n => sd_cs, sclk => sd_clk, mosi => sd_mosi,
                  miso => sd_miso, datos => datos, estado => estado);

    u_pantalla : entity work.pantalla
        port map (clk => clk, x => x, pag => pag, estado => estado, datos => datos, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
end architecture;
