-- FPGAeduDesign · Kallpax Core-20k
-- 27 · Junta dos píxeles en una palabra de 32 bits y avisa cuando la línea está completa
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity empaqueta is
    port (
        clk      : in  std_logic;
        entra    : in  std_logic;
        columna  : in  unsigned(9 downto 0);
        fila     : in  unsigned(8 downto 0);
        y, c     : in  std_logic_vector(7 downto 0);
        escribir : out std_logic := '0';
        dir      : out unsigned(9 downto 0);               -- media memoria por línea: par o impar
        palabra  : out std_logic_vector(31 downto 0);      -- Y0, Cb, Y1, Cr
        aviso    : out std_logic;                          -- cambia de valor con cada línea completa
        linea    : out unsigned(8 downto 0) := (others => '0')
    );
end entity;

architecture rtl of empaqueta is
    signal primero : std_logic_vector(15 downto 0) := (others => '0');
    signal final   : std_logic := '0';
    signal cambia  : std_logic := '0';
begin
    process (clk)
    begin
        if rising_edge(clk) then
            escribir <= '0';
            final    <= '0';
            if entra = '1' then
                if columna(0) = '0' then
                    primero <= y & c;
                else
                    escribir <= '1';
                    dir      <= fila(0) & columna(9 downto 1);
                    palabra  <= primero & y & c;
                    if columna = 639 then
                        final <= '1';
                        linea <= fila;
                    end if;
                end if;
            end if;
            if final = '1' then
                cambia <= not cambia;
            end if;
        end if;
    end process;
    aviso <= cambia;
end architecture;
