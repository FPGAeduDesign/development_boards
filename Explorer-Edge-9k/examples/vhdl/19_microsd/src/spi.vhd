-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 19 · SPI para la tarjeta: un byte de ida y uno de vuelta, a velocidad lenta o rápida
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spi is
    generic (LENTO : positive; RAPIDO : positive);    -- ciclos por medio periodo
    port (
        clk    : in  std_logic;
        veloz  : in  std_logic;                       -- '0' al iniciar la tarjeta, '1' después
        pedir  : in  std_logic;
        dato   : in  std_logic_vector(7 downto 0);
        listo  : out std_logic;
        leido  : out std_logic_vector(7 downto 0);
        sck    : out std_logic;
        mosi   : out std_logic;
        miso   : in  std_logic
    );
end entity;

architecture rtl of spi is
    signal ocupado     : std_logic := '0';
    signal reloj       : std_logic := '0';
    signal cuenta      : natural range 0 to LENTO - 1 := 0;
    signal bits        : natural range 0 to 7 := 0;
    signal sale        : std_logic_vector(7 downto 0) := (others => '1');
    signal entra       : std_logic_vector(7 downto 0) := (others => '1');
    signal medio       : natural range 0 to LENTO - 1;
begin
    medio <= RAPIDO - 1 when veloz = '1' else LENTO - 1;

    process (clk)
    begin
        if rising_edge(clk) then
            if ocupado = '0' then
                if pedir = '1' then
                    ocupado <= '1';
                    sale    <= dato;
                    cuenta  <= 0;
                    bits    <= 0;
                end if;
            elsif cuenta < medio then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if reloj = '0' then                              -- sube: se lee MISO
                    reloj <= '1';
                    entra <= entra(6 downto 0) & to_x01(miso);
                else                                             -- baja: cambia MOSI
                    reloj <= '0';
                    sale  <= sale(6 downto 0) & '1';
                    if bits = 7 then
                        ocupado <= '0';
                    else
                        bits <= bits + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    sck   <= reloj;
    mosi  <= sale(7) when ocupado = '1' else '1';
    listo <= not ocupado;
    leido <= entra;
end architecture;
