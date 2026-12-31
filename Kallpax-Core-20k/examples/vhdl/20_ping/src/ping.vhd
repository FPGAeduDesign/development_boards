-- FPGAeduDesign · Kallpax Core-20k
-- 20 · Ping: la placa responde al ping de una computadora en 192.168.100.50 (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity ping is
    generic (
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10;
        ESPERA_AJUSTE   : positive := CLK_HZ / 10
    );
    port (
        rmii_refclk        : in    std_logic;          -- 50 MHz: el reloj de todo el diseño
        rmii_crs_dv        : in    std_logic;
        rmii_rxd           : in    std_logic_vector(1 downto 0);
        rmii_tx_en         : out   std_logic;
        rmii_txd           : out   std_logic_vector(1 downto 0);
        rmii_mdc           : out   std_logic;
        rmii_mdio          : inout std_logic;
        rx                 : in    std_logic;          -- UART: cualquier byte pide los contadores
        tx                 : out   std_logic;
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0)  -- pings respondidos, en binario
    );
end entity;

architecture estructural of ping is
    signal inicio, escribe, trama, ocupado, hubo_arp, hubo_ping : std_logic;
    signal dir_e, dir_l, largo : unsigned(10 downto 0);
    signal byte, leido : std_logic_vector(7 downto 0);
    signal inicios, tramas, arps, pings : unsigned(15 downto 0);
    signal total  : unsigned(7 downto 0) := x"00";
    signal x      : unsigned(6 downto 0);
    signal pag    : unsigned(2 downto 0);
    signal px     : std_logic_vector(7 downto 0);
    signal nuevo, enviar, listo : std_logic := '0';
    signal informe : std_logic_vector(63 downto 0) := (others => '0');
    signal quedan : natural range 0 to 8 := 0;
    constant CICLOS_BIT : positive := CLK_HZ / 115_200;
begin
    u_ajusta : entity work.ajusta
        generic map (ESPERA => ESPERA_AJUSTE)
        port map (clk => rmii_refclk, mdc => rmii_mdc, mdio => rmii_mdio);

    u_recibe : entity work.recibe
        port map (clk => rmii_refclk, ocupado => ocupado, crs_dv => rmii_crs_dv, rxd => rmii_rxd,
                  inicio => inicio, escribe => escribe, dir => dir_e, byte => byte, trama => trama, largo => largo);

    u_memoria : entity work.memoria
        port map (clk => rmii_refclk, escribe => escribe, dir_e => dir_e, dato_e => byte, dir_l => dir_l, dato_l => leido);

    u_responde : entity work.responde
        port map (clk => rmii_refclk, trama => trama, largo => largo, escribe => escribe, dir_e => dir_e,
                  byte => byte, dir_l => dir_l, leido => leido, ocupado => ocupado,
                  hubo_arp => hubo_arp, hubo_ping => hubo_ping, tx_en => rmii_tx_en, txd => rmii_txd);

    u_inicios : entity work.contador port map (clk => rmii_refclk, suma => inicio, valor => inicios);
    u_tramas : entity work.contador port map (clk => rmii_refclk, suma => trama, valor => tramas);
    u_arps   : entity work.contador port map (clk => rmii_refclk, suma => hubo_arp, valor => arps);
    u_pings  : entity work.contador port map (clk => rmii_refclk, suma => hubo_ping, valor => pings);

    u_rx : entity work.receptor generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => rmii_refclk, rx => rx, dato => open, nuevo => nuevo);
    u_tx : entity work.transmisor generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => rmii_refclk, enviar => enviar, dato => informe(63 downto 56), listo => listo, tx => tx);

    process (rmii_refclk)
    begin
        if rising_edge(rmii_refclk) then
            if hubo_ping = '1' then
                total <= total + 1;
            end if;
            if nuevo = '1' then                        -- informe: inicios, tramas, ARP y ping en BCD
                informe <= std_logic_vector(inicios) & std_logic_vector(tramas) & std_logic_vector(arps) & std_logic_vector(pings);
                quedan  <= 8;
                enviar  <= '0';
            elsif enviar = '1' and listo = '1' then    -- el transmisor tomó el byte
                enviar  <= '0';
                informe <= informe(55 downto 0) & x"00";
                quedan  <= quedan - 1;
            elsif quedan /= 0 and listo = '1' then
                enviar <= '1';
            end if;
        end if;
    end process;

    led <= std_logic_vector(total);

    u_pantalla : entity work.pantalla
        port map (clk => rmii_refclk, x => x, pag => pag, tramas => tramas, arps => arps, pings => pings, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => rmii_refclk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
end architecture;
