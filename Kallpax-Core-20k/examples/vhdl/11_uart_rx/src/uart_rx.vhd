-- FPGAeduDesign · Kallpax Core-20k
-- 11 · UART: el carácter que escribes en la PC aparece en los LEDs y vuelve como eco
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity uart_rx is
    generic (BAUDIOS : positive := 115_200);
    port (
        clk : in  std_logic;
        rx  : in  std_logic;                         -- desde la PC
        tx  : out std_logic;                         -- eco hacia la PC
        led : out std_logic_vector(7 downto 0)       -- código ASCII; LD1 es el bit 0
    );
end entity;

architecture estructural of uart_rx is
    signal dato      : std_logic_vector(7 downto 0);
    signal nuevo     : std_logic;
    signal ultimo    : std_logic_vector(7 downto 0) := (others => '0');
    signal pendiente : std_logic := '0';             -- eco por enviar
    signal listo     : std_logic;
begin
    u_rx : entity work.receptor
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, rx => rx, dato => dato, nuevo => nuevo);

    u_eco : entity work.transmisor                   -- devuelve lo recibido
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, enviar => pendiente, dato => dato, listo => listo, tx => tx);

    process (clk)
    begin
        if rising_edge(clk) then
            if nuevo = '1' then
                ultimo    <= dato;
                pendiente <= '1';                    -- si el transmisor está ocupado, el eco espera
            elsif listo = '1' then
                pendiente <= '0';
            end if;
        end if;
    end process;

    led <= ultimo;
end architecture;
