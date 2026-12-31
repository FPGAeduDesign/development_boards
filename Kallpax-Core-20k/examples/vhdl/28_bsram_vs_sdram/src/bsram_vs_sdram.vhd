-- FPGAeduDesign · Kallpax Core-20k
-- 28 · BSRAM contra SDRAM: la misma cámara con las dos memorias a la vez (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity bsram_vs_sdram is
    generic (
        CUARTO          : positive := CLK_HZ / 400_000;    -- SCCB a 100 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10;         -- 100 ms
        CICLOS_PAUSA    : positive := CLK_HZ / 200          -- 5 ms entre registros
    );
    port (
        clk          : in    std_logic;
        sw           : in    std_logic_vector(2 downto 0); -- SW1: filtro; SW2: solo BSRAM; SW3: solo SDRAM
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
        tmds_data_n  : out   std_logic_vector(2 downto 0);
        -- Memoria interna del chip: estos nombres son fijos
        O_sdram_clk, O_sdram_cke, O_sdram_cs_n, O_sdram_ras_n, O_sdram_cas_n, O_sdram_wen_n : out std_logic;
        O_sdram_dqm  : out   std_logic_vector(3 downto 0);
        O_sdram_addr : out   std_logic_vector(10 downto 0);
        O_sdram_ba   : out   std_logic_vector(1 downto 0);
        IO_sdram_dq  : inout std_logic_vector(31 downto 0)
    );
end entity;

architecture estructural of bsram_vs_sdram is
    component CLKDIV
        generic (DIV_MODE : string);
        port (HCLKIN, RESETN, CALIB : in std_logic; CLKOUT : out std_logic);
    end component;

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
    signal c50                        : std_logic;
    signal cuadro, cam_cuadro         : std_logic := '0';
    signal px_ok, fi_ok               : std_logic;                       -- píxel: de la cámara y filtrado
    signal px_col, fi_col             : unsigned(9 downto 0);
    signal px_fila, fi_fila           : unsigned(8 downto 0);
    signal px_y, px_c, fi_y, fi_c     : std_logic_vector(7 downto 0);
    signal em_ok, cam_aviso, pan_aviso : std_logic;
    signal em_dir, pan_dir            : unsigned(9 downto 0);
    signal em_dato, a_sdram, de_sdram, palabra : std_logic_vector(31 downto 0);
    signal cam_linea, pan_linea       : unsigned(8 downto 0);
    signal pide, sd_escribe, hecho, vale : std_logic;
    signal bloque                     : unsigned(14 downto 0);
    signal parte                      : unsigned(3 downto 0);
    signal ind_e, ind_s               : unsigned(5 downto 0);
    signal brillo, r, g, b            : std_logic_vector(7 downto 0);
    signal cbcr                       : std_logic_vector(15 downto 0);
    signal esc_b                      : std_logic;
    signal dir_be, dir_bl             : unsigned(14 downto 0);
    signal punto, bloque_v, bloque_r, externa_r, visto : std_logic_vector(23 downto 0);
    signal x_a, x_r                   : natural range 0 to 799;
    signal y_a, y_r                   : natural range 0 to 524;
    signal hsync_o, vsync_o, de_o     : std_logic;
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

    u_div : CLKDIV                                         -- 50 MHz para la memoria
        generic map (DIV_MODE => "2")
        port map (HCLKIN => clk, RESETN => '1', CALIB => '0', CLKOUT => c50);

    -- Cámara -> filtro -> dos líneas en BSRAM -> SDRAM
    u_captura : entity work.captura
        port map (clk => clk, pclk => cam_pclk, vsync => cam_vsync, href => cam_href, d => cam_data,
                  cuadro => cuadro, listo => px_ok, columna => px_col, fila => px_fila, brillo => px_y, color => px_c);
    cam_cuadro <= cam_cuadro xor cuadro when rising_edge(clk);

    u_filtro : entity work.filtro
        port map (clk => clk, activar => sw(0), entra => px_ok, col_e => px_col, fila_e => px_fila, y_e => px_y, c_e => px_c,
                  sale => fi_ok, col_s => fi_col, fila_s => fi_fila, y_s => fi_y, c_s => fi_c);

    u_empaqueta : entity work.empaqueta
        port map (clk => clk, entra => fi_ok, columna => fi_col, fila => fi_fila, y => fi_y, c => fi_c,
                  escribir => em_ok, dir => em_dir, palabra => em_dato, aviso => cam_aviso, linea => cam_linea);

    u_lin_cam : entity work.lineas
        port map (reloj_e => clk, escribir => em_ok, dir_e => em_dir, entra => em_dato,
                  reloj_l => c50, dir_l => parte & ind_e, sale => a_sdram);

    u_gestor : entity work.gestor
        port map (clk => c50, congelar => '0', cam_cuadro => cam_cuadro, cam_aviso => cam_aviso, cam_linea => cam_linea,
                  pan_aviso => pan_aviso, pan_linea => pan_linea, pide => pide, escribir => sd_escribe,
                  bloque => bloque, hecho => hecho, parte => parte);

    u_sdram : entity work.sdram
        port map (clk => c50, pide => pide, escribir => sd_escribe, bloque => bloque, hecho => hecho,
                  ind_e => ind_e, dato_e => a_sdram, vale_s => vale, ind_s => ind_s, dato_s => de_sdram,
                  sd_clk => O_sdram_clk, sd_cke => O_sdram_cke, sd_cs_n => O_sdram_cs_n, sd_ras_n => O_sdram_ras_n,
                  sd_cas_n => O_sdram_cas_n, sd_wen_n => O_sdram_wen_n, sd_dqm => O_sdram_dqm, sd_addr => O_sdram_addr,
                  sd_ba => O_sdram_ba, sd_dq => IO_sdram_dq);

    -- SDRAM -> dos líneas en BSRAM -> pantalla
    u_lin_pan : entity work.lineas
        port map (reloj_e => c50, escribir => vale, dir_e => parte & ind_s, entra => de_sdram,
                  reloj_l => pixel, dir_l => pan_dir, sale => palabra);

    u_pantalla : entity work.pantalla
        port map (clk => pixel, x => x, y => y, aviso => pan_aviso, linea => pan_linea, dir => pan_dir,
                  palabra => palabra, brillo => brillo, cbcr => cbcr);

    -- Camino BSRAM: un solo cuadro de 160x120 dentro de la FPGA
    u_captura_b : entity work.captura_bsram
        port map (clk => clk, entra => fi_ok, columna => fi_col, fila => fi_fila, y => fi_y, c => fi_c,
                  escribir => esc_b, direccion => dir_be, punto => punto);

    u_memoria : entity work.memoria
        port map (reloj_e => clk, escribir => esc_b, dir_e => dir_be, entra => punto,
                  reloj_l => pixel, dir_l => dir_bl, sale => bloque_v);

    process (x, y)                                         -- cada punto ocupa 4x4 en el monitor
        variable f : unsigned(14 downto 0);
        variable c : unsigned(9 downto 0);
    begin
        c := to_unsigned(x, 10);
        if y < 480 then
            f := resize(to_unsigned(y, 10)(9 downto 2), 15);
        else
            f := (others => '0');
        end if;
        dir_bl <= shift_left(f, 7) + shift_left(f, 5) + c(9 downto 2);
    end process;

    process (pixel)                                        -- registra los colores y su posición
    begin
        if rising_edge(pixel) then
            x_a <= x;    y_a <= y;
            x_r <= x_a;  y_r <= y_a;
            bloque_r  <= bloque_v;
            externa_r <= brillo & cbcr;
        end if;
    end process;

    u_comparador : entity work.comparador
        port map (x => x_r, y => y_r, solo_bsram => sw(1), solo_sdram => sw(2),
                  bsram => bloque_r, sdram => externa_r, color => visto);

    u_rgb : entity work.a_rgb
        port map (clk => pixel, color => '1', y => visto(23 downto 16), cbcr => visto(15 downto 0), r => r, g => g, b => b);

    u_reloj : entity work.reloj
        port map (clk => clk, serie => serie, pixel => pixel, estable => estable);
    rst <= not estable;

    u_video : entity work.video
        port map (clk => pixel, rst => rst, hsync => hsync, vsync => vsync, de => de, x => x, y => y);

    -- Un ciclo para leer las memorias, uno para registrar y dos para convertir a RGB
    process (pixel)
    begin
        if rising_edge(pixel) then
            hsync_m <= hsync;    vsync_m <= vsync;    de_m <= de;
            hsync_n <= hsync_m;  vsync_n <= vsync_m;  de_n <= de_m;
            hsync_o <= hsync_n;  vsync_o <= vsync_n;  de_o <= de_n;
            hsync_r <= hsync_o;  vsync_r <= vsync_o;  de_r <= de_o;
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
