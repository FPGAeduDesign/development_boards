-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 11 · UART: los números que escribes en la PC aparecen en el display (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity uart_rx is
    generic (
        BAUDIOS         : positive := 115_200;
        CICLOS_REFRESCO : positive := CLK_HZ / 1000  -- 1 ms por dígito
    );
    port (
        clk : in  std_logic;
        rx  : in  std_logic;                         -- desde la PC
        tx  : out std_logic;                         -- eco hacia la PC
        seg : out std_logic_vector(7 downto 0);
        dig : out std_logic_vector(3 downto 0)       -- (0) = DIG1, el de la izquierda
    );
end entity;

architecture estructural of uart_rx is
    signal dato           : std_logic_vector(7 downto 0);
    signal nuevo          : std_logic;
    signal um, ce, de, un : natural range 0 to 9 := 0;
    signal pendiente      : std_logic := '0';  -- eco por enviar
    signal listo          : std_logic;
begin
    u_rx : entity work.receptor
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, rx => rx, dato => dato, nuevo => nuevo);

    u_eco : entity work.transmisor                   -- devuelve lo recibido
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, enviar => pendiente, dato => dato, listo => listo, tx => tx);

    -- Si el transmisor aún no termina, el eco espera (teclas seguidas)
    process (clk)
    begin
        if rising_edge(clk) then
            if nuevo = '1' then
                pendiente <= '1';
            elsif listo = '1' then
                pendiente <= '0';
            end if;
        end if;
    end process;

    -- Solo los números ('0' a '9') entran al display, empujando a los anteriores
    process (clk)
    begin
        if rising_edge(clk) then
            if nuevo = '1' and unsigned(dato) >= x"30" and unsigned(dato) <= x"39" then
                um <= ce;
                ce <= de;
                de <= un;
                un <= to_integer(unsigned(dato(3 downto 0)));
            end if;
        end if;
    end process;

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, um => um, ce => ce, de => de, un => un, seg => seg, dig => dig);
end architecture;
