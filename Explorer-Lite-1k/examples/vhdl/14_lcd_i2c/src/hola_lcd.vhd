-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 14 · Texto en un LCD 16x2 por I2C, con un contador de segundos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity hola_lcd is
    generic (
        CUARTO          : positive := CLK_HZ / 400_000;    -- I2C a unos 100 kHz (máximo del PCF8574)
        CICLOS_ARRANQUE : positive := CLK_HZ / 10;         -- 100 ms
        CICLOS_ORDEN    : positive := CLK_HZ / 200;        -- 5 ms
        CICLOS_SEGUNDO  : positive := CLK_HZ
    );
    port (
        clk      : in    std_logic;
        scl, sda : inout std_logic
    );
end entity;

architecture estructural of hola_lcd is
    signal bcd : unsigned(15 downto 0);
begin
    u_contador : entity work.contador
        generic map (CICLOS => CICLOS_SEGUNDO)
        port map (clk => clk, bcd => bcd);

    u_lcd : entity work.lcd
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE,
                     CICLOS_ORDEN => CICLOS_ORDEN, DIRECCION => LCD_DIR)
        port map (clk => clk, bcd => bcd, scl => scl, sda => sda);
end architecture;
