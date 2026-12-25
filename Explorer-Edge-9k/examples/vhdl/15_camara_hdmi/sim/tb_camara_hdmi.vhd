-- 15 · Banco de pruebas: configuración SCCB y captura de una imagen simulada

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_camara_hdmi is
end entity;

architecture sim of tb_camara_hdmi is
    signal clk, pclk             : std_logic := '0';
    signal scl, sda              : std_logic;
    signal byte                  : std_logic_vector(7 downto 0);
    signal n                     : natural;
    signal vsync, href, escribir : std_logic := '0';
    signal d                     : std_logic_vector(7 downto 0) := x"00";
    signal dir_e                 : unsigned(14 downto 0);
    signal dir_l                 : unsigned(14 downto 0) := (others => '0');
    signal nuevo, visto          : std_logic_vector(15 downto 0);
    signal fin                   : boolean := false;
begin
    scl <= 'H'; sda <= 'H';
    clk  <= not clk after 5 ns when not fin;
    pclk <= not pclk after 7 ns when not fin;

    config : entity work.ov2640
        generic map (CUARTO => 2, CICLOS_ARRANQUE => 10, CICLOS_PAUSA => 4)
        port map (clk => clk, scl => scl, sda => sda);

    camara : entity work.esclavo_i2c
        port map (scl => scl, sda => sda, byte => byte, recibidos => n);

    captura : entity work.captura
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d, cambiar => '0',
                  escribir => escribir, direccion => dir_e, pixel => nuevo);

    memoria : entity work.memoria
        port map (reloj_e => clk, escribir => escribir, dir_e => dir_e, entra => nuevo,
                  reloj_l => pclk, dir_l => dir_l, sale => visto);

    sccb : process
    begin
        wait until n = 1; assert byte = x"60" report "Dirección de la cámara incorrecta" severity failure;
        wait until n = 2; assert byte = x"FF" report "Primer registro incorrecto" severity failure;
        wait until n = 3; assert byte = x"01" report "Primer valor incorrecto" severity failure;
        wait;
    end process;

    -- 5 líneas de 320 píxeles; cada píxel vale su fila (byte alto) y su columna/2 (byte bajo)
    imagen : process
    begin
        wait until falling_edge(pclk); vsync <= '1';
        wait until falling_edge(pclk); wait until falling_edge(pclk); vsync <= '0';
        for f in 0 to 4 loop
            for i in 0 to 3 loop wait until falling_edge(pclk); end loop;
            for c in 0 to 319 loop
                href <= '1'; d <= std_logic_vector(to_unsigned(f, 8));
                wait until falling_edge(pclk);
                d <= std_logic_vector(to_unsigned(c / 2, 8));
                wait until falling_edge(pclk);
            end loop;
            href <= '0';
        end loop;
        for i in 0 to 9 loop wait until falling_edge(pclk); end loop;

        for f in 0 to 2 loop                                   -- filas 0, 2 y 4 de la cámara
            for c in 0 to 159 loop
                dir_l <= to_unsigned(f * 160 + c, 15);
                wait until falling_edge(pclk);
                assert visto = std_logic_vector(to_unsigned(f * 2, 8)) & std_logic_vector(to_unsigned(c, 8))
                    report "Píxel mal guardado" severity failure;
            end loop;
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
