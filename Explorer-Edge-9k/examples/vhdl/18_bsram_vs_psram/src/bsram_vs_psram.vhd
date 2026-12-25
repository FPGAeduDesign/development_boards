-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 18 · BSRAM contra PSRAM: la misma cámara con las dos memorias a la vez (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity bsram_vs_psram is
    generic (
        CUARTO          : positive := CLK_HZ / 400_000;    -- SCCB a 100 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 50;         -- 20 ms
        CICLOS_PAUSA    : positive := CLK_HZ / 1000        -- 1 ms entre registros
    );
    port (
        clk          : in    std_logic;
        sw           : in    std_logic_vector(2 downto 0); -- DIP 1: bytes del color; 2: solo BSRAM; 3: solo PSRAM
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
        tmds_data_n  : out   std_logic_vector(2 downto 0);
        O_psram_ck      : out   std_logic_vector(1 downto 0);   -- pines internos del chip
        O_psram_ck_n    : out   std_logic_vector(1 downto 0);
        O_psram_cs_n    : out   std_logic_vector(1 downto 0);
        O_psram_reset_n : out   std_logic_vector(1 downto 0);
        IO_psram_dq     : inout std_logic_vector(15 downto 0);
        IO_psram_rwds   : inout std_logic_vector(1 downto 0)
    );
end entity;

architecture estructural of bsram_vs_psram is
    signal mitad                      : std_logic := '0';
    signal serie, pixel, estable, rst : std_logic;
    signal hsync, vsync, de           : std_logic;
    signal hsync_r, vsync_r, de_r     : std_logic;
    signal hsync_m, vsync_m, de_m     : std_logic;
    signal x                          : natural range 0 to 799;
    signal y                          : natural range 0 to 524;
    signal visto                      : std_logic_vector(15 downto 0);
    signal bloque, externa, nuevo     : std_logic_vector(15 downto 0);
    signal escribir                   : std_logic;
    signal dir_e, dir_l               : unsigned(14 downto 0);
    signal bloque_r, externa_r        : std_logic_vector(15 downto 0);
    signal hsync_n, vsync_n, de_n     : std_logic;
    signal x_a, x_r                   : natural range 0 to 799;
    signal y_a, y_r                   : natural range 0 to 524;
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

    u_cuadros : entity work.cuadros
        generic map (RELOJ_HZ => CLK_HZ)
        port map (clk => clk, pclk => cam_pclk, vsync => cam_vsync, href => cam_href, d => cam_data, cambiar => sw(0),
                  reloj_p => pixel, x => x, y => y, color => externa,
                  O_psram_ck => O_psram_ck, O_psram_ck_n => O_psram_ck_n, O_psram_cs_n => O_psram_cs_n,
                  O_psram_reset_n => O_psram_reset_n, IO_psram_dq => IO_psram_dq, IO_psram_rwds => IO_psram_rwds);

    -- Camino BSRAM: un solo cuadro de 160x120 dentro del chip (como el ejemplo 15)
    u_captura : entity work.captura_bsram
        port map (clk => clk, pclk => cam_pclk, vsync => cam_vsync, href => cam_href, d => cam_data,
                  cambiar => sw(0), escribir => escribir, direccion => dir_e, pixel => nuevo);

    u_memoria : entity work.memoria
        port map (reloj_e => clk, escribir => escribir, dir_e => dir_e, entra => nuevo,
                  reloj_l => pixel, dir_l => dir_l, sale => bloque);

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

    process (pixel)                                        -- registra los colores y su posición
    begin
        if rising_edge(pixel) then
            x_a <= x;    y_a <= y;
            x_r <= x_a;  y_r <= y_a;
            bloque_r <= bloque;  externa_r <= externa;
        end if;
    end process;

    u_comparador : entity work.comparador
        port map (x => x_r, y => y_r, solo_bsram => sw(1), solo_psram => sw(2),
                  bsram => bloque_r, psram => externa_r, color => visto);

    u_reloj : entity work.reloj
        port map (clk => clk, serie => serie, pixel => pixel, estable => estable);
    rst <= not estable;

    u_video : entity work.video
        port map (clk => pixel, rst => rst, hsync => hsync, vsync => vsync, de => de, x => x, y => y);

    -- Tres ciclos: leer la memoria, registrar lo leído y elegir el color; los sincronismos esperan igual
    process (pixel)
    begin
        if rising_edge(pixel) then
            hsync_m <= hsync;    vsync_m <= vsync;    de_m <= de;
            hsync_n <= hsync_m;  vsync_n <= vsync_m;  de_n <= de_m;
            hsync_r <= hsync_n;  vsync_r <= vsync_n;  de_r <= de_n;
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
