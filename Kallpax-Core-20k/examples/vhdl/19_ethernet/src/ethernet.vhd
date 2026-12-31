-- FPGAeduDesign · Kallpax Core-20k
-- 19 · Ethernet: identifica el chip de red (LAN8742A) y muestra su enlace en la OLED (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity ethernet is
    generic (
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        MEDIO           : positive := CLK_HZ / 2_000_000;  -- MDC a 1 MHz
        ARRANQUE        : positive := CLK_HZ / 2;
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        rmii_mdc           : out   std_logic;
        rmii_mdio          : inout std_logic;
        rmii_tx_en         : out   std_logic;              -- en 0: la FPGA no transmite
        rmii_txd           : out   std_logic_vector(1 downto 0);
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0)  -- LD1: chip hallado; LD2: enlace
    );
end entity;

architecture estructural of ethernet is
    signal datos : red_t;
    signal x     : unsigned(6 downto 0);
    signal pag   : unsigned(2 downto 0);
    signal px    : std_logic_vector(7 downto 0);
begin
    -- Imprescindible: si TXEN queda sin conectar, el chip transmite basura y el enlace se cae
    rmii_tx_en <= '0';
    rmii_txd   <= "00";

    process (clk)
    begin
        if rising_edge(clk) then
            led    <= (others => '0');
            led(0) <= datos.hallado;
            led(1) <= datos.hallado and datos.estado(2);
        end if;
    end process;

    u_phy : entity work.phy
        generic map (MEDIO => MEDIO, ARRANQUE => ARRANQUE)
        port map (clk => clk, datos => datos, mdc => rmii_mdc, mdio => rmii_mdio);

    u_pantalla : entity work.pantalla
        port map (clk => clk, x => x, pag => pag, datos => datos, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
end architecture;
