-- FPGAeduDesign · Kallpax Core-20k
-- 29 · Salida I2S: envía cada muestra de 16 bits al amplificador (misma señal en los dos canales)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity salida_i2s is
    port (
        clk     : in  std_logic;                       -- 100 MHz
        muestra : in  signed(15 downto 0);
        bclk    : out std_logic;                       -- 100 MHz / 32 = 3,125 MHz
        lrclk   : out std_logic;                       -- bclk / 64 = 48,8 kHz
        din     : out std_logic
    );
end entity;

architecture rtl of salida_i2s is
    signal cuenta : unsigned(10 downto 0) := (others => '0');  -- 32 ciclos x 64 bits
    signal actual : signed(15 downto 0) := (others => '0');
begin
    process (clk)
        variable bit_n : natural range 0 to 31;        -- bit dentro del canal
    begin
        if rising_edge(clk) then
            cuenta <= cuenta + 1;
            if cuenta = 2047 then                      -- empieza un par de canales
                actual <= muestra;
            end if;
            if cuenta(4 downto 0) = 0 then             -- los datos cambian cuando BCLK baja
                bit_n := to_integer(cuenta(9 downto 5));
                din <= '0';
                if bit_n >= 1 and bit_n <= 16 then     -- I2S: el primer bit llega un pulso tarde
                    din <= actual(16 - bit_n);
                end if;
                lrclk <= cuenta(10);
            end if;
            bclk <= cuenta(4);
        end if;
    end process;
end architecture;
