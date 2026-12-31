-- 26 · Banco de pruebas: configuración SCCB y captura de una imagen simulada

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ov7670_color is
end entity;

architecture sim of tb_ov7670_color is
    signal clk, pclk             : std_logic := '0';
    signal scl, sda              : std_logic;
    signal byte                  : std_logic_vector(7 downto 0);
    signal n                     : natural;
    signal vsync, href, escribir : std_logic := '0';
    signal d                     : std_logic_vector(7 downto 0) := x"00";
    signal dir_e                 : unsigned(16 downto 0);
    signal dir_l                 : unsigned(16 downto 0) := (others => '0');
    signal nuevo, visto          : std_logic_vector(7 downto 0);
    signal nuevo_ok, activar     : std_logic := '0';
    signal dir_c                 : unsigned(16 downto 0);
    signal columna               : unsigned(8 downto 0);
    signal limpio                : std_logic_vector(7 downto 0);
    signal color_ok, rojo, esc_c : std_logic;
    signal color, r, g, b, py    : std_logic_vector(7 downto 0);
    signal col_c, fila_c         : unsigned(9 downto 0);
    signal dir_ce                : unsigned(12 downto 0);
    signal dir_cl                : unsigned(12 downto 0) := (others => '0');
    signal cbcr_e, cbcr, pc      : std_logic_vector(15 downto 0);
    signal fin                   : boolean := false;
begin
    scl <= 'H'; sda <= 'H';
    clk  <= not clk after 5 ns when not fin;
    pclk <= not pclk after 21 ns when not fin;              -- casi 25 MHz, sin sincronía con clk

    config : entity work.ov7670
        generic map (CUARTO => 2, CICLOS_ARRANQUE => 10, CICLOS_PAUSA => 4)
        port map (clk => clk, scl => scl, sda => sda);

    camara : entity work.esclavo_i2c
        port map (scl => scl, sda => sda, byte => byte, recibidos => n);

    captura : entity work.captura
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d,
                  escribir => nuevo_ok, direccion => dir_c, columna => columna, gris => nuevo,
                  color_ok => color_ok, rojo => rojo, color => color, col_c => col_c, fila_c => fila_c);

    croma : entity work.croma
        port map (clk => clk, muestra => color_ok, rojo => rojo, dato => color, col => col_c, fila => fila_c,
                  escribir => esc_c, direccion => dir_ce, cbcr => cbcr_e);

    mem_color : entity work.memoria_color
        port map (reloj_e => clk, escribir => esc_c, dir_e => dir_ce, entra => cbcr_e,
                  reloj_l => pclk, dir_l => dir_cl, sale => cbcr);

    rgb : entity work.a_rgb
        port map (clk => clk, color => '1', y => py, cbcr => pc, r => r, g => g, b => b);

    conversion : process                                   -- rojo, verde, azul puros y un gris
        type caso_t is record y, cb, cr, r, g, b : natural; end record;
        type casos_t is array (0 to 3) of caso_t;
        constant CASOS : casos_t := ((76, 85, 255, 255, 0, 0), (150, 44, 21, 0, 255, 0),
                                     (29, 255, 107, 0, 0, 255), (90, 128, 128, 90, 90, 90));
    begin
        for i in CASOS'range loop
            py <= std_logic_vector(to_unsigned(CASOS(i).y, 8));
            pc <= std_logic_vector(to_unsigned(CASOS(i).cb, 8)) & std_logic_vector(to_unsigned(CASOS(i).cr, 8));
            for k in 0 to 3 loop wait until rising_edge(clk); end loop;
            assert abs (to_integer(unsigned(r)) - CASOS(i).r) <= 3 and abs (to_integer(unsigned(g)) - CASOS(i).g) <= 3
                and abs (to_integer(unsigned(b)) - CASOS(i).b) <= 3 report "Conversión a RGB incorrecta" severity failure;
        end loop;
        wait;
    end process;

    filtro : entity work.filtro
        port map (clk => clk, activar => activar, entra_ok => nuevo_ok, dir_entra => dir_c, columna => columna,
                  entra => nuevo, escribir => escribir, dir_sale => dir_e, sale => limpio);

    memoria : entity work.memoria
        port map (reloj_e => clk, escribir => escribir, dir_e => dir_e, entra => limpio,
                  reloj_l => pclk, dir_l => dir_l, sale => visto);

    sccb : process
    begin
        wait until n = 1; assert byte = x"42" report "Dirección de la cámara incorrecta" severity failure;
        wait until n = 2; assert byte = x"12" report "Primer registro incorrecto" severity failure;
        wait until n = 3; assert byte = x"80" report "Primer valor incorrecto" severity failure;
        wait;
    end process;

    -- Dos cuadros iguales de 8 líneas: el primero sin filtro y el segundo con filtro. Cada bloque de
    -- 2x2 promedia base + 1, y cada fila guardada lleva además un desplazamiento que imita el ruido
    imagen : process
        type ruido_t is array (0 to 3) of integer;
        constant RUIDO : ruido_t := (0, 30, -20, 6);
        variable base, v : integer;
    begin
        for cuadro in 0 to 1 loop
            wait until falling_edge(pclk); vsync <= '1';
            for i in 0 to 9 loop wait until falling_edge(pclk); end loop;
            vsync <= '0';
            for f in 0 to 7 loop
                for i in 0 to 3 loop wait until falling_edge(pclk); end loop;
                for c in 0 to 639 loop
                    base := 40 + (c / 2) mod 150 + RUIDO(f / 2);
                    href <= '1'; d <= std_logic_vector(to_unsigned(base + c mod 2 + 2 * (f mod 2), 8));
                    wait until falling_edge(pclk);
                    if c mod 2 = 0 then                        -- color: Cb y Cr distintos en cada bloque
                        d <= std_logic_vector(to_unsigned(60 + c / 8, 8));
                    else
                        d <= std_logic_vector(to_unsigned(200 - c / 8, 8));
                    end if;
                    wait until falling_edge(pclk);
                end loop;
                href <= '0';
            end loop;
            for i in 0 to 399 loop wait until falling_edge(pclk); end loop;

            for f in 0 to 3 loop
                for c in 0 to 319 loop
                    dir_l <= to_unsigned(f * 320 + c, 17);
                    wait until falling_edge(pclk);
                    v := to_integer(unsigned(visto)) - (40 + c mod 150 + 1);
                    if cuadro = 0 then
                        assert v = RUIDO(f) report "Punto mal promediado" severity failure;
                    else
                        assert abs v <= 5 report "El filtro no quitó la línea" severity failure;
                    end if;
                end loop;
            end loop;
            for c in 0 to 79 loop
                dir_cl <= to_unsigned(c, 13);
                wait until falling_edge(pclk);
                assert unsigned(cbcr(15 downto 8)) = 60 + c and unsigned(cbcr(7 downto 0)) = 200 - c
                    report "Color mal promediado" severity failure;
            end loop;
            activar <= '1';
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
