-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 24 · Recibe la cámara en YUV, la pasa a color y guarda los píxeles de dos en dos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity captura is
    generic (ANCHO : positive; ALTO : positive);
    port (
        clk         : in  std_logic;                       -- 54 MHz
        pclk        : in  std_logic;                       -- reloj que entrega la cámara
        vsync, href : in  std_logic;
        d           : in  std_logic_vector(7 downto 0);
        gris        : in  std_logic;                       -- '1' descarta el color
        escribir    : out std_logic;
        direccion   : out unsigned(9 downto 0);            -- mitad (línea par/impar) y par de píxeles
        dato        : out std_logic_vector(31 downto 0);
        aviso       : out std_logic;                       -- cambia cuando hay una línea completa
        numero      : out unsigned(8 downto 0)             -- número de esa línea
    );
end entity;

-- La cámara envía Y0 Cb Y1 Cr: cada dos píxeles comparten el color. Con el cuarto byte se
-- convierten los dos, uno detrás del otro, y se guardan juntos
architecture rtl of captura is
    signal hay, vs, hr    : std_logic;
    signal byte           : std_logic_vector(7 downto 0);
    signal vs_a, hr_a, av : std_logic := '0';
    signal turno          : unsigned(1 downto 0) := "00";  -- cuál de los cuatro bytes toca
    signal col, fila      : unsigned(9 downto 0) := (others => '0');
    signal y0, y1, azul   : std_logic_vector(7 downto 0) := (others => '0');
    signal luz, cb, cr    : std_logic_vector(7 downto 0) := (others => '0');
    signal luz_2          : std_logic_vector(7 downto 0) := (others => '0');
    signal rgb, previo    : std_logic_vector(15 downto 0) := (others => '0');
    signal paso           : std_logic_vector(3 downto 0) := "0000";
begin
    u_muestreo : entity work.muestreo
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d,
                  hay => hay, vs => vs, hr => hr, dato => byte);

    u_rgb : entity work.yuv_rgb
        port map (clk => clk, y => luz, cb => cb, cr => cr, rgb => rgb);

    aviso <= av;

    process (clk)
    begin
        if rising_edge(clk) then
            -- Los dos píxeles pasan por el conversor, que tarda dos ciclos
            paso     <= paso(2 downto 0) & '0';
            escribir <= '0';
            if paso(0) = '1' then luz <= luz_2; end if;
            if paso(2) = '1' then previo <= rgb; end if;
            if paso(3) = '1' then
                dato     <= rgb & previo;
                escribir <= '1';
            end if;

            if hay = '1' then                              -- llegó un byte
                vs_a <= vs;  hr_a <= hr;
                if vs = '1' and vs_a = '0' then            -- cuadro nuevo
                    fila <= (others => '0');
                elsif hr = '0' and hr_a = '1' then         -- terminó una línea
                    if fila < ALTO then
                        av     <= not av;
                        numero <= fila(8 downto 0);
                    end if;
                    fila <= fila + 1;
                end if;

                if hr = '0' then
                    col   <= (others => '0');
                    turno <= "00";
                else
                    turno <= turno + 1;
                    case turno is
                        when "00"   => y0   <= byte;
                        when "01"   => azul <= byte;
                        when "10"   => y1   <= byte;
                        when others =>
                            col <= col + 2;
                            if col < ANCHO and fila < ALTO then
                                luz       <= y0;
                                luz_2     <= y1;
                                direccion <= fila(0) & col(9 downto 1);
                                paso(0)   <= '1';
                                if gris = '1' then
                                    cb <= x"80";  cr <= x"80";
                                else
                                    cb <= azul;   cr <= byte;
                                end if;
                            end if;
                    end case;
                end if;
            end if;
        end if;
    end process;
end architecture;
