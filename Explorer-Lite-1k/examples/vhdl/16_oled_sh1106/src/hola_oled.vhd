-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 16 · Texto en una OLED SH1106 de 1,3" por I2C, con un contador de segundos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity hola_oled is
    generic (
        CUARTO          : positive := CLK_HZ / 800_000;    -- I2C a unos 200 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10;
        CICLOS_SEGUNDO  : positive := CLK_HZ
    );
    port (
        clk      : in    std_logic;
        scl, sda : inout std_logic
    );
end entity;

architecture estructural of hola_oled is
    signal bcd : unsigned(15 downto 0);
    signal x   : unsigned(6 downto 0);
    signal pag : unsigned(2 downto 0);
    signal px  : std_logic_vector(7 downto 0);
begin
    u_contador : entity work.contador
        generic map (CICLOS => CICLOS_SEGUNDO)
        port map (clk => clk, bcd => bcd);

    u_pantalla : entity work.pantalla
        port map (x => x, pag => pag, bcd => bcd, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE, GIRADA => OLED_GIRADA)
        port map (clk => clk, x => x, pag => pag, px => px, scl => scl, sda => sda);
end architecture;
