-- FPGAeduDesign · Kallpax Core-20k
-- 13 · MCP3208: lee un canal del ADC por SPI y entrega el código y los milivoltios
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mcp3208 is
    generic (
        MEDIO         : positive;                      -- ciclos de reloj por medio ciclo de SCLK
        CICLOS_ESPERA : positive                       -- pausa entre medidas
    );
    port (
        clk    : in  std_logic;
        canal  : in  std_logic_vector(2 downto 0);
        codigo : out unsigned(11 downto 0);            -- 0 a 4095
        mv     : out unsigned(11 downto 0);            -- 0 a 3299 mV (referencia de 3,3 V)
        nuevo  : out std_logic;                        -- pulso: hay una medida nueva
        sclk   : out std_logic;
        mosi   : out std_logic;                        -- hacia DIN del ADC
        miso   : in  std_logic;                        -- desde DOUT del ADC
        cs_n   : out std_logic
    );
end entity;

architecture rtl of mcp3208 is
    -- 19 pulsos: inicio, modo, D2 D1 D0, muestreo, bit nulo y 12 datos
    signal activo  : std_logic := '0';
    signal fase    : std_logic := '0';                  -- nivel de SCLK
    signal cuenta  : natural range 0 to MEDIO - 1 := 0;
    signal espera  : natural range 0 to CICLOS_ESPERA - 1 := 0;
    signal pulso   : natural range 0 to 18 := 0;
    signal orden   : std_logic_vector(4 downto 0) := (others => '0');
    signal entra   : std_logic_vector(11 downto 0) := (others => '0');
    signal sinc    : std_logic_vector(1 downto 0) := "00";
    signal listo   : std_logic := '0';
    signal dato    : unsigned(11 downto 0) := (others => '0');
    signal producto : unsigned(23 downto 0) := (others => '0');
    signal listo_2 : std_logic := '0';
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sinc  <= sinc(0) & miso;
            listo <= '0';
            if activo = '0' then
                if espera = CICLOS_ESPERA - 1 then
                    espera <= 0;
                    activo <= '1';
                    orden  <= "11" & canal;             -- inicio, un solo canal, número
                    pulso  <= 0;
                    cuenta <= 0;
                    fase   <= '0';
                else
                    espera <= espera + 1;
                end if;
            elsif cuenta /= MEDIO - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if fase = '0' then
                    fase <= '1';                        -- sube SCLK: el ADC lee la orden
                else
                    fase  <= '0';
                    entra <= entra(10 downto 0) & sinc(1);  -- dato estable desde la bajada anterior
                    orden <= orden(3 downto 0) & '0';
                    if pulso = 18 then
                        activo <= '0';
                        listo  <= '1';
                    else
                        pulso <= pulso + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    process (clk)                                       -- mV = código x 3300 / 4096
    begin
        if rising_edge(clk) then
            listo_2 <= listo;
            nuevo   <= listo_2;
            if listo = '1' then
                dato <= unsigned(entra);
            end if;
            producto <= dato * to_unsigned(3300, 12);
        end if;
    end process;

    codigo <= dato;
    mv     <= producto(23 downto 12);
    sclk   <= fase;
    mosi   <= orden(4);
    cs_n   <= not activo;
end architecture;
