-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 10 · UART: la placa envía un mensaje a la PC cada segundo (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity uart_tx is
    generic (
        BAUDIOS    : positive := 115_200;
        CICLOS_SEG : positive := CLK_HZ              -- 1 s
    );
    port (
        clk : in  std_logic;
        tx  : out std_logic                          -- hacia la PC
    );
end entity;

architecture estructural of uart_tx is
    signal seg1, enviar, listo : std_logic;
    signal dato : std_logic_vector(7 downto 0);
begin
    u_divisor : entity work.divisor
        generic map (CICLOS => CICLOS_SEG)
        port map (clk => clk, pulso => seg1);

    u_mensaje : entity work.mensaje
        port map (clk => clk, empezar => seg1, listo => listo, enviar => enviar, dato => dato);

    u_tx : entity work.transmisor
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, enviar => enviar, dato => dato, listo => listo, tx => tx);
end architecture;
