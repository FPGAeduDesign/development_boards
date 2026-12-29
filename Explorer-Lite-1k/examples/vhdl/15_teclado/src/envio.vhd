-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 15 · Guarda la tecla nueva hasta que el transmisor la toma
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity envio is
    port (
        clk    : in  std_logic;
        nueva  : in  std_logic;
        letra  : in  std_logic_vector(7 downto 0);
        listo  : in  std_logic;
        enviar : out std_logic;
        dato   : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of envio is
    signal pendiente : std_logic := '0';
    signal guardada  : std_logic_vector(7 downto 0) := x"00";
begin
    enviar <= pendiente;
    dato   <= guardada;

    process (clk)
    begin
        if rising_edge(clk) then
            if nueva = '1' then
                guardada  <= letra;
                pendiente <= '1';
            elsif listo = '1' then
                pendiente <= '0';
            end if;
        end if;
    end process;
end architecture;
