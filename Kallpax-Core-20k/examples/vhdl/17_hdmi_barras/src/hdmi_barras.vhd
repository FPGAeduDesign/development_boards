-- FPGAeduDesign · Kallpax Core-20k
-- 17 · HDMI: barras de color a 640x480 (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity hdmi_barras is
    port (
        clk          : in  std_logic;
        tmds_clk_p   : out std_logic;
        tmds_clk_n   : out std_logic;
        tmds_data_p  : out std_logic_vector(2 downto 0);  -- (0) azul, (1) verde, (2) rojo
        tmds_data_n  : out std_logic_vector(2 downto 0)
    );
end entity;

architecture estructural of hdmi_barras is
    signal serie, pixel, estable, rst : std_logic;
    signal hsync, vsync, de           : std_logic;
    signal x                          : natural range 0 to 799;
    signal r, g, b                    : std_logic_vector(7 downto 0);
    signal sinc                       : std_logic_vector(1 downto 0);
    signal s0, s1, s2                 : std_logic_vector(9 downto 0);
begin
    u_reloj : entity work.reloj
        port map (clk => clk, serie => serie, pixel => pixel, estable => estable);

    rst  <= not estable;
    sinc <= not vsync & not hsync;                    -- en 640x480 los pulsos son negativos

    u_video : entity work.video
        port map (clk => pixel, rst => rst, hsync => hsync, vsync => vsync, de => de, x => x, y => open);

    u_barras : entity work.barras
        port map (x => x, r => r, g => g, b => b);

    u_azul  : entity work.tmds port map (clk => pixel, rst => rst, de => de, d => b, c => sinc, q => s0);
    u_verde : entity work.tmds port map (clk => pixel, rst => rst, de => de, d => g, c => "00", q => s1);
    u_rojo  : entity work.tmds port map (clk => pixel, rst => rst, de => de, d => r, c => "00", q => s2);

    u_s0 : entity work.serial generic map (VERDADERO => false) port map (serie => serie, pixel => pixel, rst => rst, dato => s0,
                                        p => tmds_data_p(0), n => tmds_data_n(0));
    u_s1 : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => s1,
                                        p => tmds_data_p(1), n => tmds_data_n(1));
    u_s2 : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => s2,
                                        p => tmds_data_p(2), n => tmds_data_n(2));
    u_ck : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => "0000011111",
                                        p => tmds_clk_p, n => tmds_clk_n);
end architecture;
