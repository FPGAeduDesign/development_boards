-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 17 · Recibe la cámara y junta los píxeles de dos en dos, línea por línea
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity captura is
    generic (ANCHO : positive; ALTO : positive);
    port (
        clk         : in  std_logic;                       -- 27 MHz
        pclk        : in  std_logic;                       -- reloj que entrega la cámara
        vsync, href : in  std_logic;
        d           : in  std_logic_vector(7 downto 0);
        cambiar     : in  std_logic;                       -- '1' intercambia los dos bytes
        escribir    : out std_logic;
        direccion   : out unsigned(8 downto 0);            -- mitad (línea par/impar) y par de píxeles
        dato        : out std_logic_vector(31 downto 0);
        aviso       : out std_logic;                       -- cambia cuando hay una línea completa
        numero      : out unsigned(7 downto 0)             -- número de esa línea
    );
end entity;

architecture rtl of captura is
    signal vs_r, vs_a, hr_r, hr_a  : std_logic := '0';
    signal d_r, primero            : std_logic_vector(7 downto 0) := (others => '0');
    signal previo                  : std_logic_vector(15 downto 0) := (others => '0');
    signal segundo, av             : std_logic := '0';
    signal col, fila               : unsigned(9 downto 0) := (others => '0');
    signal hay, vs_m, hr_m : std_logic;
    signal d_m             : std_logic_vector(7 downto 0);
begin
    u_muestreo : entity work.muestreo
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d,
                  hay => hay, vs => vs_m, hr => hr_m, dato => d_m);

    aviso <= av;

    process (clk)
        variable p : std_logic_vector(15 downto 0);
    begin
        if rising_edge(clk) then
            escribir <= '0';
            if hay = '1' then                              -- llegó un byte
            vs_r <= vs_m;  hr_r <= hr_m;  d_r <= d_m;
            vs_a <= vs_r;   hr_a <= hr_r;
            if vs_r = '1' and vs_a = '0' then              -- cuadro nuevo
                fila <= (others => '0');
            elsif hr_r = '0' and hr_a = '1' then           -- terminó una línea
                if fila < ALTO then
                    av     <= not av;
                    numero <= fila(7 downto 0);
                end if;
                fila <= fila + 1;
            end if;
            if hr_r = '0' then
                col     <= (others => '0');
                segundo <= '0';
            else
                segundo <= not segundo;
                if segundo = '0' then
                    primero <= d_r;
                else
                    if cambiar = '1' then p := d_r & primero; else p := primero & d_r; end if;
                    col <= col + 1;
                    if col(0) = '0' then
                        previo <= p;                       -- píxel par: espera a su pareja
                    elsif col < ANCHO and fila < ALTO then
                        escribir  <= '1';
                        direccion <= fila(0) & col(8 downto 1);
                        dato      <= p & previo;
                    end if;
                end if;
            end if;
            end if;
        end if;
    end process;
end architecture;
