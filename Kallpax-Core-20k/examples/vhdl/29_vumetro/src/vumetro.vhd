-- FPGAeduDesign · Kallpax Core-20k
-- 29 · Vúmetro: el sonido del jack en los LEDs, el parlante y la PC (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity vumetro is
    generic (BAUDIOS : positive := 115_200);
    port (
        clk             : in  std_logic;
        scki, bck, lrck : out std_logic;               -- relojes del PCM1808
        dout            : in  std_logic;               -- sus datos
        sw              : in  std_logic_vector(2 downto 0);  -- SW1 enciende el parlante; SW2 y SW3, volumen
        bclk, lrclk     : out std_logic;               -- relojes del amplificador
        din, sd_mode    : out std_logic;               -- sus datos; sd_mode = '0' lo apaga
        tx              : out std_logic;               -- audio hacia la PC
        led             : out std_logic_vector(7 downto 0)
    );
end entity;

architecture estructural of vumetro is
    signal izquierda, derecha : signed(15 downto 0);
    signal suma               : signed(16 downto 0);
    signal mono               : signed(15 downto 0);
    signal parlante           : signed(15 downto 0);
    signal hacia_pc           : signed(15 downto 0);
    signal nueva, enviar      : std_logic;
    signal audio              : std_logic_vector(7 downto 0);
begin
    u_entrada : entity work.entrada_i2s
        port map (clk => clk, scki => scki, bck => bck, lrck => lrck, dout => dout,
                  izquierda => izquierda, derecha => derecha, nueva => nueva);

    suma <= resize(izquierda, 17) + resize(derecha, 17);
    mono <= suma(16 downto 1);                         -- el promedio de los dos canales

    sd_mode <= sw(0);

    u_volumen : entity work.volumen
        port map (clk => clk, nivel => sw(2 downto 1), entrada => mono, salida => parlante);

    u_salida : entity work.salida_i2s
        port map (clk => clk, muestra => parlante, bclk => bclk, lrclk => lrclk, din => din);

    u_nivel : entity work.nivel
        port map (clk => clk, nueva => nueva, muestra => mono, led => led);

    hacia_pc <= shift_left(parlante, 2);               -- 8000 x 4 aprovecha los 8 bits

    u_promedio : entity work.promedio
        port map (clk => clk, nueva => nueva, muestra => hacia_pc, enviar => enviar, audio => audio);

    u_tx : entity work.transmisor
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, enviar => enviar, dato => audio, listo => open, tx => tx);
end architecture;
