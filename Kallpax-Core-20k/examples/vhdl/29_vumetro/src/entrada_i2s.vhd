-- FPGAeduDesign · Kallpax Core-20k
-- 29 · Entrada I2S: da los relojes al PCM1808 y recibe sus muestras
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity entrada_i2s is
    port (
        clk       : in  std_logic;                     -- 100 MHz
        scki      : out std_logic;                     -- 100 MHz / 8 = 12,5 MHz (256 x lrck)
        bck       : out std_logic;                     -- 100 MHz / 32 = 3,125 MHz
        lrck      : out std_logic;                     -- bck / 64 = 48,8 kHz; '0' = izquierdo
        dout      : in  std_logic;
        izquierda : out signed(15 downto 0);
        derecha   : out signed(15 downto 0);
        nueva     : out std_logic                      -- pulso: hay un par de muestras
    );
end entity;

architecture rtl of entrada_i2s is
    signal cuenta    : unsigned(10 downto 0) := (others => '0');  -- 32 ciclos x 64 bits
    signal dato_s    : std_logic_vector(1 downto 0) := "00";      -- sincronizador
    signal recibidos : signed(15 downto 0) := (others => '0');
begin
    process (clk)
        variable bit_n : natural range 0 to 31;        -- bit dentro del canal
    begin
        if rising_edge(clk) then
            cuenta <= cuenta + 1;
            scki   <= cuenta(2);
            bck    <= cuenta(4);
            lrck   <= cuenta(10);
            dato_s <= dato_s(0) & dout;

            nueva <= '0';
            bit_n := to_integer(cuenta(9 downto 5));
            if cuenta(4 downto 0) = 18 then            -- el dato se lee cuando BCK sube
                if bit_n >= 1 and bit_n <= 16 then     -- I2S: el primer bit llega un pulso tarde
                    recibidos <= recibidos(14 downto 0) & dato_s(1);
                elsif bit_n = 17 then                  -- de los 24 bits usamos los 16 más altos
                    if cuenta(10) = '0' then
                        izquierda <= recibidos;
                    else
                        derecha <= recibidos;
                        nueva   <= '1';
                    end if;
                end if;
            end if;
        end if;
    end process;
end architecture;
