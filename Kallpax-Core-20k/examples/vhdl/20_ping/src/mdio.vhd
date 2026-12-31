-- FPGAeduDesign · Kallpax Core-20k
-- 20 · MDIO: lee o escribe un registro del chip de red (bus de gestión)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mdio is
    generic (MEDIO : positive);                        -- ciclos de reloj por medio ciclo de MDC
    port (
        clk     : in    std_logic;
        empezar : in    std_logic;                     -- pulso: leer el registro 'reg'
        escribir : in   std_logic;                     -- '1' junto a 'empezar': escribir 'valor'
        valor   : in    std_logic_vector(15 downto 0);
        dir     : in    unsigned(4 downto 0);          -- dirección del chip
        reg     : in    unsigned(4 downto 0);
        dato    : out   std_logic_vector(15 downto 0);
        listo   : out   std_logic;                     -- pulso: 'dato' ya es válido
        mdc     : out   std_logic;
        mdio    : inout std_logic
    );
end entity;

architecture rtl of mdio is
    -- 32 unos, "0110" (leer), dirección, registro; 2 bits de cambio de sentido y 16 de datos
    signal trama  : std_logic_vector(63 downto 0) := (others => '1');
    signal activo : std_logic := '0';
    signal fase   : std_logic := '0';
    signal cuenta : natural range 0 to MEDIO - 1 := 0;
    signal n      : natural range 0 to 63 := 0;
    signal entra  : std_logic_vector(15 downto 0) := (others => '0');
    signal sinc   : std_logic_vector(1 downto 0) := "11";
    signal maneja : std_logic;
    signal escribe : std_logic := '0';
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sinc  <= sinc(0) & to_x01(mdio);
            listo <= '0';
            if activo = '0' then
                if empezar = '1' then
                    escribe <= escribir;
                    if escribir = '1' then
                        trama <= x"FFFFFFFF" & "0101" & std_logic_vector(dir) & std_logic_vector(reg) & "10" & valor;
                    else
                        trama <= x"FFFFFFFF" & "0110" & std_logic_vector(dir) & std_logic_vector(reg) & "11" & x"FFFF";
                    end if;
                    activo <= '1';
                    n      <= 0;
                    cuenta <= 0;
                    fase   <= '0';
                end if;
            elsif cuenta /= MEDIO - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if fase = '0' then                     -- sube MDC
                    fase <= '1';
                    if n >= 48 then
                        entra <= entra(14 downto 0) & sinc(1);
                    end if;
                else                                   -- baja MDC: siguiente bit
                    fase  <= '0';
                    trama <= trama(62 downto 0) & '1';
                    if n = 63 then
                        activo <= '0';
                        listo  <= '1';
                    else
                        n <= n + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    mdc  <= fase;
    maneja <= '1' when activo = '1' and (n < 46 or escribe = '1') else '0';  -- después responde el chip
    mdio   <= trama(63) when maneja = '1' else 'Z';
    dato <= entra;
end architecture;
