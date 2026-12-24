-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 13 · Flash SPI: muestra en el display lo que dice la memoria (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity flash_spi is
    generic (
        CICLOS_PAUSA    : positive := CLK_HZ / 10;     -- relee 5 veces por segundo
        CICLOS_REFRESCO : positive := CLK_HZ / 1000
    );
    port (
        clk        : in  std_logic;
        sw         : in  std_logic_vector(1 downto 0);  -- DIP 1 y 2: qué mostrar
        flash_cs   : out std_logic;
        flash_clk  : out std_logic;
        flash_mosi : out std_logic;
        flash_miso : in  std_logic;
        seg        : out std_logic_vector(7 downto 0);
        dig        : out std_logic_vector(3 downto 0)
    );
end entity;

architecture estructural of flash_spi is
    signal id    : std_logic_vector(23 downto 0);
    signal datos : std_logic_vector(31 downto 0);
    signal num   : std_logic_vector(15 downto 0);
begin
    u_lector : entity work.lector
        generic map (CICLOS_PAUSA => CICLOS_PAUSA)
        port map (clk => clk, id => id, datos => datos, cs_n => flash_cs,
                  sck => flash_clk, mosi => flash_mosi, miso => flash_miso);

    num <= id(23 downto 8)        when sw = "00" else   -- ambos OFF: fabricante y tipo
           x"00" & id(7 downto 0) when sw = "10" else   -- DIP 2: capacidad
           datos(31 downto 16)    when sw = "01" else   -- DIP 1: bytes 0 y 1
           datos(15 downto 0);                          -- ambos ON: bytes 2 y 3

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, num => num, seg => seg, dig => dig);
end architecture;
