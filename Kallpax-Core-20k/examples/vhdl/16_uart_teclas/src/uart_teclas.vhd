-- FPGAeduDesign · Kallpax Core-20k
-- 16 · Teclado: las teclas 1 a 8 de la PC tocan notas, de Do a Do (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity uart_teclas is
    generic (
        BAUDIOS     : positive := 115_200;
        CICLOS_NOTA : positive := CLK_HZ / 10 * 3     -- cada nota dura 0,3 s
    );
    port (
        clk              : in  std_logic;
        rx               : in  std_logic;              -- teclas desde la PC
        tx               : out std_logic;              -- audio hacia la PC
        bclk, lrclk, din : out std_logic;
        sd_mode          : out std_logic;
        led              : out std_logic_vector(7 downto 0)  -- la nota que suena
    );
end entity;

architecture estructural of uart_teclas is
    signal dato   : std_logic_vector(7 downto 0);
    signal nuevo  : std_logic;
    signal nota   : natural range 0 to 7 := 0;
    signal quedan : natural range 0 to CICLOS_NOTA := 0;
    signal suena  : std_logic := '0';
begin
    u_rx : entity work.receptor
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, rx => rx, dato => dato, nuevo => nuevo);

    process (clk)
    begin
        if rising_edge(clk) then
            -- '1' a '8' (x31 a x38) empiezan una nota
            if nuevo = '1' and unsigned(dato) >= x"31" and unsigned(dato) <= x"38" then
                nota   <= to_integer(unsigned(dato)) - 16#31#;
                quedan <= CICLOS_NOTA;
            elsif quedan /= 0 then
                quedan <= quedan - 1;
            end if;

            suena <= '0';
            if quedan /= 0 then
                suena <= '1';
            end if;
        end if;
    end process;

    u_sonido : entity work.sonido
        generic map (BAUDIOS => BAUDIOS)
        port map (clk => clk, nota => nota, suena => suena, tx => tx,
                  bclk => bclk, lrclk => lrclk, din => din, sd_mode => sd_mode);

    process (suena, nota)                              -- un LED por nota
    begin
        led <= (others => '0');
        if suena = '1' then
            led(nota) <= '1';
        end if;
    end process;
end architecture;
