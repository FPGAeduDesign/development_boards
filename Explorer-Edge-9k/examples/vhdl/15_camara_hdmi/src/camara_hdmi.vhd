-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 15 · Cámara OV2640 en el monitor, 160x120 ampliado a 640x480 (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity camara_hdmi is
    generic (
        CUARTO          : positive := CLK_HZ / 400_000;    -- SCCB a 100 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 50;         -- 20 ms
        CICLOS_PAUSA    : positive := CLK_HZ / 1000        -- 1 ms entre registros
    );
    port (
        clk          : in    std_logic;
        sw           : in    std_logic;                    -- DIP 1: intercambia bytes del color
        cam_xclk     : out   std_logic;
        cam_pclk     : in    std_logic;
        cam_vsync    : in    std_logic;
        cam_href     : in    std_logic;
        cam_data     : in    std_logic_vector(7 downto 0); -- PDATA2..PDATA9 de la placa
        cam_scl      : inout std_logic;
        cam_sda      : inout std_logic;
        tmds_clk_p   : out   std_logic;
        tmds_clk_n   : out   std_logic;
        tmds_data_p  : out   std_logic_vector(2 downto 0);
        tmds_data_n  : out   std_logic_vector(2 downto 0)
    );
end entity;

architecture estructural of camara_hdmi is
    signal mitad                      : std_logic := '0';
    signal serie, pixel, estable, rst : std_logic;
    signal hsync, vsync, de           : std_logic;
    signal hsync_r, vsync_r, de_r     : std_logic;
    signal hsync_m, vsync_m, de_m     : std_logic;
    signal x                          : natural range 0 to 799;
    signal y                          : natural range 0 to 524;
    signal escribir                   : std_logic;
    signal dir_e, dir_l               : unsigned(14 downto 0);
    signal nuevo, visto               : std_logic_vector(15 downto 0);
    signal r, g, b                    : std_logic_vector(7 downto 0);
    signal sinc                       : std_logic_vector(1 downto 0);
    signal s0, s1, s2                 : std_logic_vector(9 downto 0);
begin
    process (clk)
    begin
        if rising_edge(clk) then
            mitad <= not mitad;                            -- 13,5 MHz para la cámara
        end if;
    end process;
    cam_xclk <= mitad;

    u_config : entity work.ov2640
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE, CICLOS_PAUSA => CICLOS_PAUSA)
        port map (clk => clk, scl => cam_scl, sda => cam_sda);

    u_captura : entity work.captura
        port map (clk => clk, pclk => cam_pclk, vsync => cam_vsync, href => cam_href, d => cam_data,
                  cambiar => sw, escribir => escribir, direccion => dir_e, pixel => nuevo);

    u_memoria : entity work.memoria
        port map (reloj_e => clk, escribir => escribir, dir_e => dir_e, entra => nuevo,
                  reloj_l => pixel, dir_l => dir_l, sale => visto);

    u_reloj : entity work.reloj
        port map (clk => clk, serie => serie, pixel => pixel, estable => estable);
    rst <= not estable;

    u_video : entity work.video
        port map (clk => pixel, rst => rst, hsync => hsync, vsync => vsync, de => de, x => x, y => y);

    -- Cada píxel guardado ocupa un cuadrado de 4x4 en el monitor
    process (x, y)
        variable f : unsigned(14 downto 0);
        variable c : unsigned(9 downto 0);
    begin
        c := to_unsigned(x, 10);
        if y < 480 then
            f := resize(to_unsigned(y, 10)(9 downto 2), 15);
        else
            f := (others => '0');
        end if;
        dir_l <= shift_left(f, 7) + shift_left(f, 5) + c(9 downto 2);
    end process;

    -- Un ciclo para leer la memoria y otro para registrar el color antes de codificarlo
    process (pixel)
    begin
        if rising_edge(pixel) then
            hsync_m <= hsync;    vsync_m <= vsync;    de_m <= de;
            hsync_r <= hsync_m;  vsync_r <= vsync_m;  de_r <= de_m;
            r <= visto(15 downto 11) & visto(15 downto 13);
            g <= visto(10 downto 5)  & visto(10 downto 9);
            b <= visto(4 downto 0)   & visto(4 downto 2);
        end if;
    end process;

    sinc <= not vsync_r & not hsync_r;

    u_azul  : entity work.tmds port map (clk => pixel, rst => rst, de => de_r, d => b, c => sinc, q => s0);
    u_verde : entity work.tmds port map (clk => pixel, rst => rst, de => de_r, d => g, c => "00", q => s1);
    u_rojo  : entity work.tmds port map (clk => pixel, rst => rst, de => de_r, d => r, c => "00", q => s2);

    u_s0 : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => s0,
                                        p => tmds_data_p(0), n => tmds_data_n(0));
    u_s1 : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => s1,
                                        p => tmds_data_p(1), n => tmds_data_n(1));
    u_s2 : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => s2,
                                        p => tmds_data_p(2), n => tmds_data_n(2));
    u_ck : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => "0000011111",
                                        p => tmds_clk_p, n => tmds_clk_n);
end architecture;
