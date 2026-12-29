-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 18 · Regla electrónica con OLED: la distancia del HC-SR04 en número y en barra
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity distancia_oled is
    generic (
        CICLOS_DISPARO  : positive := CLK_HZ / 100_000;    -- 10 us
        CICLOS_PERIODO  : positive := CLK_HZ / 10;         -- 10 medidas por segundo
        CICLOS_PASO     : positive := CLK_HZ / 171_821;    -- 5,82 us por milímetro (aire a 20 °C)
        CUARTO          : positive := CLK_HZ / 800_000;    -- I2C a unos 200 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk      : in    std_logic;
        vcc      : out   std_logic;                        -- alimentación del sensor
        gnd      : out   std_logic;
        disparo  : out   std_logic;
        eco      : in    std_logic;
        scl, sda : inout std_logic
    );
end entity;

architecture estructural of distancia_oled is
    signal um, ce, de, un : natural range 0 to 9;
    signal x              : unsigned(6 downto 0);
    signal pag            : unsigned(2 downto 0);
    signal px             : std_logic_vector(7 downto 0);
    signal m3, m2, m1, m0 : natural range 0 to 9;
    signal nueva          : std_logic;
    signal medida, estable : unsigned(15 downto 0);
begin
    vcc <= '1';
    gnd <= '0';

    u_medidor : entity work.medidor
        generic map (CICLOS_DISPARO => CICLOS_DISPARO, CICLOS_PERIODO => CICLOS_PERIODO, CICLOS_PASO => CICLOS_PASO)
        port map (clk => clk, eco => eco, disparo => disparo, um => m3, ce => m2, de => m1, un => m0, nueva => nueva);

    u_filtro : entity work.filtro
        port map (clk => clk, nueva => nueva, medida => medida, estable => estable);

    medida <= to_unsigned(m3, 4) & to_unsigned(m2, 4) & to_unsigned(m1, 4) & to_unsigned(m0, 4);
    um <= to_integer(estable(15 downto 12));
    ce <= to_integer(estable(11 downto 8));
    de <= to_integer(estable(7 downto 4));
    un <= to_integer(estable(3 downto 0));

    u_pantalla : entity work.pantalla
        port map (x => x, pag => pag, um => um, ce => ce, de => de, un => un, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE, GIRADA => OLED_GIRADA)
        port map (clk => clk, x => x, pag => pag, px => px, scl => scl, sda => sda);
end architecture;
