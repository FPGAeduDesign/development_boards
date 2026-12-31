-- FPGAeduDesign · Kallpax Core-20k
-- 22 · Flash SPI: identifica la memoria que guarda la configuración (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity flash is
    generic (
        MEDIO           : positive := CLK_HZ / 2_000_000;  -- SPI a 1 MHz
        ESPERA          : positive := CLK_HZ / 1_000;
        REBOTE          : positive := CLK_HZ / 50;
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        btn                : in    std_logic;          -- S1: volver a leer
        rx                 : in    std_logic;          -- UART: cualquier byte pide lo leído
        tx                 : out   std_logic;
        flash_cs_n, flash_sclk, flash_mosi : out std_logic;
        flash_miso         : in    std_logic;
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0)  -- código del fabricante
    );
end entity;

architecture estructural of flash is
    constant CICLOS_BIT : positive := CLK_HZ / 115_200;
    signal datos : datos_t;
    signal listo, repetir, nuevo, libre : std_logic;
    signal sinc : std_logic_vector(1 downto 0) := "00";
    signal calma : natural range 0 to REBOTE := 0;
    signal enviar : std_logic := '0';
    signal direccion : unsigned(15 downto 0);
    signal informe : std_logic_vector(datos_t'length + 15 downto 0) := (others => '0');  -- lo leído y la dirección
    signal quedan : natural range 0 to LEIDOS + 2 := 0;
    signal x : unsigned(6 downto 0);
    signal pag : unsigned(2 downto 0);
    signal px : std_logic_vector(7 downto 0);
begin
    u_lector : entity work.lector generic map (MEDIO => MEDIO, ESPERA => ESPERA)
        port map (clk => clk, repetir => repetir, datos => datos, direccion => direccion, listo => listo,
                  cs_n => flash_cs_n, sclk => flash_sclk, mosi => flash_mosi, miso => flash_miso);
    u_pantalla : entity work.pantalla
        port map (clk => clk, x => x, pag => pag, datos => datos, listo => listo, direccion => direccion, px => px);
    u_oled : entity work.oled generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
    u_rx : entity work.receptor generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => clk, rx => rx, dato => open, nuevo => nuevo);
    u_tx : entity work.transmisor generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => clk, enviar => enviar, dato => informe(informe'high downto informe'high - 7), listo => libre, tx => tx);

    led <= datos(datos'high downto datos'high - 7);

    process (clk)
    begin
        if rising_edge(clk) then
            -- S1 sin rebotes: un pulso al pulsarlo
            sinc    <= sinc(0) & btn;
            repetir <= '0';
            if sinc(1) = '0' then
                calma <= 0;
            elsif calma /= REBOTE then
                calma <= calma + 1;
                if calma = REBOTE - 1 then
                    repetir <= '1';
                end if;
            end if;

            if nuevo = '1' then
                informe <= datos & std_logic_vector(direccion);
                quedan  <= LEIDOS + 2;
            end if;
            if enviar = '1' and libre = '1' then
                enviar  <= '0';
                informe <= informe(informe'high - 8 downto 0) & x"00";
                quedan  <= quedan - 1;
            elsif enviar = '0' and quedan /= 0 and libre = '1' then
                enviar <= '1';
            end if;
        end if;
    end process;
end architecture;
