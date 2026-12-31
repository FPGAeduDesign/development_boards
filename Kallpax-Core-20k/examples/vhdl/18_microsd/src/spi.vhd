-- FPGAeduDesign · Kallpax Core-20k
-- 18 · SPI: envía un byte y recibe otro a la vez (modo 0)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity spi is
    generic (MEDIO : positive);                        -- ciclos de reloj por medio ciclo de SCLK
    port (
        clk     : in  std_logic;
        empezar : in  std_logic;                       -- pulso: enviar 'envia'
        envia   : in  std_logic_vector(7 downto 0);
        recibe  : out std_logic_vector(7 downto 0);
        listo   : out std_logic;                       -- pulso: 'recibe' ya es válido
        sclk    : out std_logic;
        mosi    : out std_logic;
        miso    : in  std_logic
    );
end entity;

architecture rtl of spi is
    signal activo : std_logic := '0';
    signal fase   : std_logic := '0';
    signal cuenta : natural range 0 to MEDIO - 1 := 0;
    signal bits   : natural range 0 to 7 := 0;
    signal sale   : std_logic_vector(7 downto 0) := x"FF";
    signal entra  : std_logic_vector(7 downto 0) := x"FF";
    signal sinc   : std_logic_vector(1 downto 0) := "11";
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sinc  <= sinc(0) & miso;
            listo <= '0';
            if activo = '0' then
                if empezar = '1' then
                    activo <= '1';
                    sale   <= envia;
                    cuenta <= 0;
                    bits   <= 0;
                    fase   <= '0';
                end if;
            elsif cuenta /= MEDIO - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if fase = '0' then
                    fase <= '1';
                else
                    fase  <= '0';
                    entra <= entra(6 downto 0) & sinc(1);
                    sale  <= sale(6 downto 0) & '1';
                    if bits = 7 then
                        activo <= '0';
                        listo  <= '1';
                    else
                        bits <= bits + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    sclk   <= fase;
    mosi   <= sale(7);
    recibe <= entra;
end architecture;
