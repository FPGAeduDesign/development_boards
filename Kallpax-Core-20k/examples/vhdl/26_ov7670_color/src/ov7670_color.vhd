-- FPGAeduDesign · Kallpax Core-20k
-- 26 · Cámara OV7670 a color, 320x240 ampliado a 640x480 (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity ov7670_color is
    generic (
        CUARTO          : positive := CLK_HZ / 400_000;    -- SCCB a 100 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10;         -- 100 ms
        CICLOS_PAUSA    : positive := CLK_HZ / 200          -- 5 ms entre registros
    );
    port (
        clk          : in    std_logic;
        sw           : in    std_logic_vector(1 downto 0); -- SW1: escala de grises; SW2: filtro
        cam_xclk     : out   std_logic;
        cam_pclk     : in    std_logic;
        cam_vsync    : in    std_logic;
        cam_href     : in    std_logic;
        cam_data     : in    std_logic_vector(7 downto 0); -- PDATA2..PDATA9 del conector
        cam_scl      : inout std_logic;
        cam_sda      : inout std_logic;
        led          : out   std_logic;
        tmds_clk_p   : out   std_logic;
        tmds_clk_n   : out   std_logic;
        tmds_data_p  : out   std_logic_vector(2 downto 0);
        tmds_data_n  : out   std_logic_vector(2 downto 0)
    );
end entity;

architecture estructural of ov7670_color is
    signal divisor                    : unsigned(1 downto 0) := "00";
    signal cuadros                    : unsigned(4 downto 0) := "00000";
    signal vs_s                       : std_logic_vector(2 downto 0) := "000";
    signal serie, pixel, estable, rst : std_logic;
    signal hsync, vsync, de           : std_logic;
    signal hsync_r, vsync_r, de_r     : std_logic;
    signal hsync_m, vsync_m, de_m     : std_logic;
    signal hsync_n, vsync_n, de_n     : std_logic;
    signal x                          : natural range 0 to 799;
    signal y                          : natural range 0 to 524;
    signal escribir                   : std_logic;
    signal dir_e, dir_l               : unsigned(16 downto 0);
    signal nuevo_ok                   : std_logic;
    signal dir_c                      : unsigned(16 downto 0);
    signal columna                    : unsigned(8 downto 0);
    signal limpio                     : std_logic_vector(7 downto 0);
    signal nuevo, visto, r, g, b      : std_logic_vector(7 downto 0);
    signal color_ok, rojo, esc_c      : std_logic;
    signal color                      : std_logic_vector(7 downto 0);
    signal col_c, fila_c              : unsigned(9 downto 0);
    signal dir_ce, dir_cl             : unsigned(12 downto 0);
    signal cbcr_e, cbcr               : std_logic_vector(15 downto 0);
    signal ver_color                  : std_logic;
    signal sinc                       : std_logic_vector(1 downto 0);
    signal s0, s1, s2                 : std_logic_vector(9 downto 0);
begin
    process (clk)
    begin
        if rising_edge(clk) then
            divisor <= divisor + 1;
        end if;
    end process;
    cam_xclk <= divisor(1);                                -- 100 MHz / 4 = 25 MHz para la cámara

    process (clk)                                          -- LD1 parpadea si la cámara entrega imagen
    begin
        if rising_edge(clk) then
            vs_s <= vs_s(1 downto 0) & cam_vsync;
            if vs_s(2) = '0' and vs_s(1) = '1' then
                cuadros <= cuadros + 1;
            end if;
        end if;
    end process;
    led <= cuadros(3);

    u_config : entity work.ov7670
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE, CICLOS_PAUSA => CICLOS_PAUSA)
        port map (clk => clk, scl => cam_scl, sda => cam_sda);

    u_captura : entity work.captura
        port map (clk => clk, pclk => cam_pclk, vsync => cam_vsync, href => cam_href, d => cam_data,
                  escribir => nuevo_ok, direccion => dir_c, columna => columna, gris => nuevo,
                  color_ok => color_ok, rojo => rojo, color => color, col_c => col_c, fila_c => fila_c);

    u_croma : entity work.croma
        port map (clk => clk, muestra => color_ok, rojo => rojo, dato => color, col => col_c, fila => fila_c,
                  escribir => esc_c, direccion => dir_ce, cbcr => cbcr_e);

    u_mem_color : entity work.memoria_color
        port map (reloj_e => clk, escribir => esc_c, dir_e => dir_ce, entra => cbcr_e,
                  reloj_l => pixel, dir_l => dir_cl, sale => cbcr);

    u_rgb : entity work.a_rgb
        port map (clk => pixel, color => ver_color, y => visto, cbcr => cbcr, r => r, g => g, b => b);

    u_filtro : entity work.filtro
        port map (clk => clk, activar => sw(1), entra_ok => nuevo_ok, dir_entra => dir_c, columna => columna,
                  entra => nuevo, escribir => escribir, dir_sale => dir_e, sale => limpio);

    u_memoria : entity work.memoria
        port map (reloj_e => clk, escribir => escribir, dir_e => dir_e, entra => limpio,
                  reloj_l => pixel, dir_l => dir_l, sale => visto);

    u_reloj : entity work.reloj
        port map (clk => clk, serie => serie, pixel => pixel, estable => estable);
    rst <= not estable;

    u_video : entity work.video
        port map (clk => pixel, rst => rst, hsync => hsync, vsync => vsync, de => de, x => x, y => y);

    -- Cada punto de brillo ocupa 2x2 en el monitor (fila x 320 + columna) y cada bloque de color,
    -- 8x8 (fila x 80 + columna)
    process (x, y)
        variable f : unsigned(16 downto 0);
        variable c : unsigned(9 downto 0);
        variable k : unsigned(12 downto 0);
    begin
        c := to_unsigned(x, 10);
        if y < 480 then
            f := resize(to_unsigned(y, 10)(9 downto 1), 17);
        else
            f := (others => '0');
        end if;
        dir_l  <= shift_left(f, 8) + shift_left(f, 6) + c(9 downto 1);
        k      := resize(f(7 downto 2), 13);
        dir_cl <= shift_left(k, 6) + shift_left(k, 4) + c(9 downto 3);
    end process;

    ver_color <= not sw(0);

    -- Un ciclo para leer las memorias y dos para convertir a RGB
    process (pixel)
    begin
        if rising_edge(pixel) then
            hsync_m <= hsync;    vsync_m <= vsync;    de_m <= de;
            hsync_n <= hsync_m;  vsync_n <= vsync_m;  de_n <= de_m;
            hsync_r <= hsync_n;  vsync_r <= vsync_n;  de_r <= de_n;
        end if;
    end process;

    sinc <= not vsync_r & not hsync_r;

    u_azul  : entity work.tmds port map (clk => pixel, rst => rst, de => de_r, d => b, c => sinc, q => s0);
    u_verde : entity work.tmds port map (clk => pixel, rst => rst, de => de_r, d => g, c => "00", q => s1);
    u_rojo  : entity work.tmds port map (clk => pixel, rst => rst, de => de_r, d => r, c => "00", q => s2);

    u_s0 : entity work.serial generic map (VERDADERO => false) port map (serie => serie, pixel => pixel, rst => rst, dato => s0,
                                        p => tmds_data_p(0), n => tmds_data_n(0));
    u_s1 : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => s1,
                                        p => tmds_data_p(1), n => tmds_data_n(1));
    u_s2 : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => s2,
                                        p => tmds_data_p(2), n => tmds_data_n(2));
    u_ck : entity work.serial port map (serie => serie, pixel => pixel, rst => rst, dato => "0000011111",
                                        p => tmds_clk_p, n => tmds_clk_n);
end architecture;
