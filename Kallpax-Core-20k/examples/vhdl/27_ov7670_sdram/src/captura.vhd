-- FPGAeduDesign · Kallpax Core-20k
-- 27 · Recibe 640x480 y entrega cada píxel con su brillo y su color
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- La cámara envía dos bytes por píxel: el brillo (Y) y uno de color, que alterna Cb y Cr.

entity captura is
    port (
        clk         : in  std_logic;                       -- 100 MHz
        pclk        : in  std_logic;                       -- reloj que entrega la cámara
        vsync, href : in  std_logic;
        d           : in  std_logic_vector(7 downto 0);
        cuadro      : out std_logic := '0'; -- '1' un ciclo al empezar un cuadro
        listo       : out std_logic := '0'; -- '1' un ciclo por píxel
        columna     : out unsigned(9 downto 0);
        fila        : out unsigned(8 downto 0);
        brillo      : out std_logic_vector(7 downto 0);
        color       : out std_logic_vector(7 downto 0)     -- Cb en columnas pares, Cr en impares
    );
end entity;

architecture rtl of captura is
    signal hay, vs, hr : std_logic;
    signal dato        : std_logic_vector(7 downto 0);
    signal vs_a, hr_a  : std_logic := '0';
    signal segundo     : std_logic := '0';
    signal col, lin    : unsigned(9 downto 0) := (others => '0');
    signal y           : std_logic_vector(7 downto 0) := x"00";
begin
    u_muestreo : entity work.muestreo
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d,
                  hay => hay, vs => vs, hr => hr, dato => dato);

    process (clk)
    begin
        if rising_edge(clk) then
            listo  <= '0';
            cuadro <= '0';
            if hay = '1' then                              -- llegó un byte
                vs_a <= vs;  hr_a <= hr;
                if vs = '1' and vs_a = '0' then            -- cuadro nuevo
                    lin    <= (others => '0');
                    cuadro <= '1';
                elsif hr = '0' and hr_a = '1' then         -- terminó una línea
                    lin <= lin + 1;
                end if;
                if hr = '0' then
                    col     <= (others => '0');
                    segundo <= '0';
                else
                    segundo <= not segundo;
                    if segundo = '0' then
                        y <= dato;
                    else
                        col     <= col + 1;
                        columna <= col;
                        fila    <= lin(8 downto 0);
                        brillo  <= y;
                        color   <= dato;
                        if col < 640 and lin < 480 then
                            listo <= '1';
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;
end architecture;
