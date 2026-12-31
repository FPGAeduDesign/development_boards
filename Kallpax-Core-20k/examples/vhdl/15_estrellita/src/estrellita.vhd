-- FPGAeduDesign · Kallpax Core-20k
-- 15 · Estrellita: suena en el parlante y en la PC, por la UART (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity estrellita is
    generic (TIEMPO : positive := CLK_HZ / 1000 * 160);  -- la nota corta dura 2 tiempos: 0,32 s
    port (
        clk              : in  std_logic;
        tx               : out std_logic;
        bclk, lrclk, din : out std_logic;
        sd_mode          : out std_logic;
        led              : out std_logic_vector(7 downto 0)  -- la nota que suena
    );
end entity;

architecture estructural of estrellita is
    signal nota  : natural range 0 to 7;
    signal suena : std_logic;
begin
    u_melodia : entity work.melodia
        generic map (TIEMPO => TIEMPO)
        port map (clk => clk, nota => nota, suena => suena);

    u_sonido : entity work.sonido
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
