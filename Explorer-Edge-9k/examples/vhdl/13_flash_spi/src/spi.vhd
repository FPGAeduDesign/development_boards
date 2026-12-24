-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 13 · SPI: envía un byte y recibe otro a la vez (modo 0)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity spi is
    generic (MEDIO : positive := 4);                  -- ciclos por medio periodo (3,4 MHz)
    port (
        clk    : in  std_logic;
        pedir  : in  std_logic;                       -- '1' con un byte válido
        dato   : in  std_logic_vector(7 downto 0);
        listo  : out std_logic;
        leido  : out std_logic_vector(7 downto 0);
        sck    : out std_logic;
        mosi   : out std_logic;
        miso   : in  std_logic
    );
end entity;

architecture rtl of spi is
    signal ocupado       : std_logic := '0';
    signal reloj         : std_logic := '0';
    signal cuenta        : natural range 0 to MEDIO - 1 := 0;
    signal bits          : natural range 0 to 7 := 0;
    signal sale, entra   : std_logic_vector(7 downto 0) := (others => '0');
begin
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
            elsif cuenta /= MEDIO - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if reloj = '0' then                              -- sube: se lee MISO
                    reloj <= '1';
                    entra <= entra(6 downto 0) & miso;
                else                                             -- baja: cambia MOSI
                    reloj <= '0';
                    sale  <= sale(6 downto 0) & '0';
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
    mosi  <= sale(7);
    listo <= not ocupado;
    leido <= entra;
end architecture;
