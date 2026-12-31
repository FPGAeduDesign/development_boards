-- 28 · Banco de pruebas: una imagen simulada va de la cámara a la SDRAM y vuelve a la pantalla

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_bsram_vs_sdram is
end entity;

architecture sim of tb_bsram_vs_sdram is
    signal clk, c50, pclk, pixel       : std_logic := '0';
    signal fin                         : boolean := false;
    signal scl, sda                    : std_logic;
    signal byte                        : std_logic_vector(7 downto 0);
    signal n                           : natural;
    signal vsync, href, activar        : std_logic := '0';
    signal d                           : std_logic_vector(7 downto 0) := x"00";
    signal cuadro, px_ok, fi_ok, em_ok : std_logic;
    signal cam_cuadro                  : std_logic := '0';
    signal cam_aviso, pan_aviso        : std_logic;
    signal px_col, fi_col, em_dir, pan_dir : unsigned(9 downto 0);
    signal px_fila, fi_fila, cam_linea, pan_linea : unsigned(8 downto 0);
    signal px_y, px_c, fi_y, fi_c, brillo : std_logic_vector(7 downto 0);
    signal em_dato, a_sdram, de_sdram, palabra : std_logic_vector(31 downto 0);
    signal pide, sd_escribe, hecho, vale : std_logic;
    signal bloque                      : unsigned(14 downto 0);
    signal parte                       : unsigned(3 downto 0);
    signal ind_e, ind_s                : unsigned(5 downto 0);
    signal esc_b                       : std_logic;
    signal dir_be                      : unsigned(14 downto 0);
    signal dir_bl                      : unsigned(14 downto 0) := (others => '0');
    signal punto, bloque_v, visto      : std_logic_vector(23 downto 0);
    signal cx                          : natural range 0 to 799 := 0;
    signal cy                          : natural range 0 to 524 := 0;
    signal solo_b, solo_s              : std_logic := '0';
    signal cbcr                        : std_logic_vector(15 downto 0);
    signal x                           : natural range 0 to 799 := 700;
    signal y                           : natural range 0 to 524 := 523;
    signal sclk, cke, cs, ras, cas, we : std_logic;
    signal dqm                         : std_logic_vector(3 downto 0);
    signal addr                        : std_logic_vector(10 downto 0);
    signal ba                          : std_logic_vector(1 downto 0);
    signal dq                          : std_logic_vector(31 downto 0);
begin
    scl <= 'H'; sda <= 'H';
    clk   <= not clk after 5 ns when not fin;
    c50   <= not c50 after 10 ns when not fin;
    pclk  <= not pclk after 21 ns when not fin;            -- casi 25 MHz, sin sincronía con clk
    pixel <= not pixel after 20 ns when not fin;

    config : entity work.ov7670
        generic map (CUARTO => 2, CICLOS_ARRANQUE => 10, CICLOS_PAUSA => 4)
        port map (clk => clk, scl => scl, sda => sda);
    esclavo : entity work.esclavo_i2c
        port map (scl => scl, sda => sda, byte => byte, recibidos => n);

    captura : entity work.captura
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d,
                  cuadro => cuadro, listo => px_ok, columna => px_col, fila => px_fila, brillo => px_y, color => px_c);
    cam_cuadro <= cam_cuadro xor cuadro when rising_edge(clk);
    filtro : entity work.filtro
        port map (clk => clk, activar => activar, entra => px_ok, col_e => px_col, fila_e => px_fila, y_e => px_y, c_e => px_c,
                  sale => fi_ok, col_s => fi_col, fila_s => fi_fila, y_s => fi_y, c_s => fi_c);
    empaqueta : entity work.empaqueta
        port map (clk => clk, entra => fi_ok, columna => fi_col, fila => fi_fila, y => fi_y, c => fi_c,
                  escribir => em_ok, dir => em_dir, palabra => em_dato, aviso => cam_aviso, linea => cam_linea);
    lin_cam : entity work.lineas
        port map (reloj_e => clk, escribir => em_ok, dir_e => em_dir, entra => em_dato,
                  reloj_l => c50, dir_l => parte & ind_e, sale => a_sdram);
    gestor : entity work.gestor
        port map (clk => c50, congelar => '0', cam_cuadro => cam_cuadro, cam_aviso => cam_aviso, cam_linea => cam_linea,
                  pan_aviso => pan_aviso, pan_linea => pan_linea, pide => pide, escribir => sd_escribe,
                  bloque => bloque, hecho => hecho, parte => parte);
    controlador : entity work.sdram
        generic map (ARRANQUE => 20)
        port map (clk => c50, pide => pide, escribir => sd_escribe, bloque => bloque, hecho => hecho,
                  ind_e => ind_e, dato_e => a_sdram, vale_s => vale, ind_s => ind_s, dato_s => de_sdram,
                  sd_clk => sclk, sd_cke => cke, sd_cs_n => cs, sd_ras_n => ras, sd_cas_n => cas, sd_wen_n => we,
                  sd_dqm => dqm, sd_addr => addr, sd_ba => ba, sd_dq => dq);
    memoria : entity work.modelo_sdram
        port map (clk => sclk, cke => cke, cs_n => cs, ras_n => ras, cas_n => cas, wen_n => we,
                  dqm => dqm, addr => addr, ba => ba, dq => dq);
    lin_pan : entity work.lineas
        port map (reloj_e => c50, escribir => vale, dir_e => parte & ind_s, entra => de_sdram,
                  reloj_l => pixel, dir_l => pan_dir, sale => palabra);
    pantalla : entity work.pantalla
        port map (clk => pixel, x => x, y => y, aviso => pan_aviso, linea => pan_linea, dir => pan_dir,
                  palabra => palabra, brillo => brillo, cbcr => cbcr);

    captura_b : entity work.captura_bsram
        port map (clk => clk, entra => fi_ok, columna => fi_col, fila => fi_fila, y => fi_y, c => fi_c,
                  escribir => esc_b, direccion => dir_be, punto => punto);
    memoria_b : entity work.memoria
        port map (reloj_e => clk, escribir => esc_b, dir_e => dir_be, entra => punto,
                  reloj_l => pixel, dir_l => dir_bl, sale => bloque_v);
    comparador : entity work.comparador
        port map (x => cx, y => cy, solo_bsram => solo_b, solo_sdram => solo_s,
                  bsram => x"112233", sdram => x"445566", color => visto);

    lados : process                                        -- qué memoria se ve en cada lado
    begin
        cx <= 200; cy <= 200; wait for 1 ns; assert visto = x"112233" report "Izquierda debe ser BSRAM" severity failure;
        cx <= 500; wait for 1 ns; assert visto = x"445566" report "Derecha debe ser SDRAM" severity failure;
        cx <= 320; wait for 1 ns; assert visto = x"FF8080" report "Falta la línea divisoria" severity failure;
        solo_b <= '1'; cx <= 500; wait for 1 ns; assert visto = x"112233" report "Todo debe ser BSRAM" severity failure;
        solo_b <= '0'; solo_s <= '1'; cx <= 200; wait for 1 ns; assert visto = x"445566" report "Todo debe ser SDRAM" severity failure;
        wait;
    end process;

    sccb : process
    begin
        wait until n = 1; assert byte = x"42" report "Dirección de la cámara incorrecta" severity failure;
        wait until n = 2; assert byte = x"12" report "Primer registro incorrecto" severity failure;
        wait;
    end process;

    -- Dos cuadros de 4 líneas: el primero sin filtro y el segundo con filtro. Cada línea lleva un
    -- desplazamiento que imita el ruido. Después de cada cuadro se recorre la pantalla y se compara
    imagen : process
        type ruido_t is array (0 to 3) of integer;
        constant RUIDO : ruido_t := (0, 30, -20, 6);
        variable v, base : integer;
    begin
        wait for 5 us;
        for k in 0 to 1 loop
            for f in 0 to 3 loop
                for c in 0 to 639 loop
                    wait until falling_edge(pclk);
                    href <= '1'; d <= std_logic_vector(to_unsigned(40 + k + c mod 150 + RUIDO(f), 8));
                    wait until falling_edge(pclk);
                    if c mod 2 = 0 then                    -- color: Cb y Cr
                        d <= std_logic_vector(to_unsigned((c / 2 + f) mod 256, 8));
                    else
                        d <= std_logic_vector(to_unsigned(255 - (c / 2 + f) mod 256, 8));
                    end if;
                end loop;
                wait until falling_edge(pclk); href <= '0';
                for i in 0 to 286 loop wait until falling_edge(pclk); end loop;   -- pausa real entre líneas
            end loop;
            wait for 20 us;
            wait until falling_edge(pclk); vsync <= '1';
            for i in 0 to 9 loop wait until falling_edge(pclk); end loop;
            vsync <= '0';
            wait for 2 us;

            for c in 0 to 159 loop                         -- la BSRAM guardó uno de cada cuatro píxeles
                dir_bl <= to_unsigned(c, 15);
                wait until rising_edge(pixel); wait for 1 ns;
                assert to_integer(unsigned(bloque_v(23 downto 16))) = 40 + k + (4 * c) mod 150
                    and to_integer(unsigned(bloque_v(15 downto 8))) = (2 * c) mod 256
                    and to_integer(unsigned(bloque_v(7 downto 0))) = 255 - (2 * c) mod 256
                    report "Punto equivocado en la BSRAM" severity failure;
            end loop;

            wait until rising_edge(pixel); y <= 524;
            for f in -1 to 3 loop
                for c in 0 to 799 loop
                    if f >= 0 then y <= f; end if;
                    x <= c;
                    wait until rising_edge(pixel);
                    wait for 1 ns;
                    if f >= 0 and c < 640 then
                        v    := to_integer(unsigned(brillo)) - (40 + k + c mod 150);
                        base := (c / 2 + f) mod 256;
                        assert unsigned(cbcr(15 downto 8)) = base and unsigned(cbcr(7 downto 0)) = 255 - base
                            report "Color equivocado en la pantalla" severity failure;
                        if k = 0 then
                            assert v = RUIDO(f) report "Brillo equivocado en la pantalla" severity failure;
                        else
                            assert abs v <= 5 report "El filtro no quitó la línea" severity failure;
                        end if;
                    end if;
                end loop;
            end loop;
            y <= 523; x <= 700;
            activar <= '1';
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
