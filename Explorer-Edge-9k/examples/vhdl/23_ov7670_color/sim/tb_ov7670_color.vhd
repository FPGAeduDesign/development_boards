-- 23 · Banco de pruebas: cámara y pantalla a distinto ritmo; cada imagen mostrada debe ser de un solo cuadro

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ov7670_color is
end entity;

architecture sim of tb_ov7670_color is
    constant ANCHO : positive := 64;
    constant ALTO  : positive := 8;
    signal clk, pclk, reloj_p : std_logic := '0';
    signal vsync, href        : std_logic := '0';
    signal d                  : std_logic_vector(7 downto 0) := x"00";
    signal x                  : natural range 0 to 799 := 0;
    signal y                  : natural range 0 to 524 := 0;
    signal color              : std_logic_vector(15 downto 0);
    signal ck, cs_n           : std_logic_vector(1 downto 0);
    signal dq                 : std_logic_vector(15 downto 0);
    signal rwds               : std_logic_vector(1 downto 0);
    signal fin                : boolean := false;
begin
    clk     <= not clk     after 18.5 ns when not fin;       -- 27 MHz
    pclk    <= not pclk    after 37 ns   when not fin;       -- 13,5 MHz
    reloj_p <= not reloj_p after 19.8 ns when not fin;       -- 25,2 MHz

    uut : entity work.cuadros
        generic map (RELOJ_HZ => 27_000_000, ANCHO => ANCHO, ALTO => ALTO)
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d, gris => '0',
                  reloj_p => reloj_p, x => x, y => y, color => color,
                  O_psram_ck => ck, O_psram_ck_n => open, O_psram_cs_n => cs_n, O_psram_reset_n => open,
                  IO_psram_dq => dq, IO_psram_rwds => rwds);

    memoria : entity work.modelo_psram
        port map (ck => ck(0), cs_n => cs_n(0), dq => dq);

    -- Sin color, el brillo llega entero a los 6 bits del verde. El píxel par lleva el número de cuadro
    -- (3 bits) y de línea (3 bits); el impar, el número de pareja
    camara : process
        variable cuadro : natural := 0;
        procedure espera (n : natural) is
        begin
            for i in 1 to n loop wait until falling_edge(pclk); end loop;
        end procedure;
    begin
        vsync <= '1'; espera(3); vsync <= '0'; espera(20);
        for f in 0 to ALTO - 1 loop
            for c in 0 to ANCHO - 1 loop
                href <= '1';
                if c mod 2 = 0 then
                    d <= std_logic_vector(to_unsigned(cuadro mod 8, 3)) & std_logic_vector(to_unsigned(f, 3)) & "00";
                else
                    d <= std_logic_vector(to_unsigned(c / 2, 6)) & "00";
                end if;
                espera(1);
                d <= x"80";                                  -- Cb o Cr: sin color
                espera(1);
            end loop;
            href <= '0';
            espera(60);
        end loop;
        espera(150);
        cuadro := cuadro + 1;
    end process;

    -- Pantalla de 2*ANCHO x 2*ALTO, con márgenes
    barrido : process (reloj_p)
    begin
        if rising_edge(reloj_p) then
            if x = 399 then
                x <= 0;
                if y = 2 * ALTO + 3 then y <= 0; else y <= y + 1; end if;
            else
                x <= x + 1;
            end if;
        end if;
    end process;

    comprobar : process (reloj_p)
        variable x_a, y_a, pantallas, cambios : natural := 0;
        variable listo                        : boolean := false;
        variable cuadro, anterior             : std_logic_vector(2 downto 0);
    begin
        if rising_edge(reloj_p) then
            if now > 1 ms then
            if x_a < 2 * ANCHO and y_a < 2 * ALTO then           -- color corresponde a x, y anteriores
                if x_a = 0 and y_a = 0 then
                    anterior := cuadro;
                    cuadro   := color(10 downto 8);
                    listo    := true;
                    if pantallas > 0 and cuadro /= anterior then cambios := cambios + 1; end if;
                    pantallas := pantallas + 1;
                end if;
                if listo then
                    if (x_a / 2) mod 2 = 0 then
                        assert color(10 downto 8) = cuadro
                            report "Tearing: una imagen mezcla dos cuadros" severity failure;
                        assert to_integer(unsigned(color(7 downto 5))) = y_a / 2
                            report "Línea equivocada en y=" & integer'image(y_a) severity failure;
                    else
                        assert to_integer(unsigned(color(10 downto 5))) = x_a / 4
                            report "Píxel en mal sitio en x=" & integer'image(x_a) severity failure;
                    end if;
                end if;
            end if;
            end if;
            x_a := x;  y_a := y;
            if pantallas = 30 and not fin then
                assert cambios > 5 report "La imagen no se actualiza" severity failure;
                report "Prueba terminada";
                fin <= true;
            end if;
        end if;
    end process;
end architecture;
