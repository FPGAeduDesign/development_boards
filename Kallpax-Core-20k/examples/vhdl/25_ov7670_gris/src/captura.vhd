-- FPGAeduDesign · Kallpax Core-20k
-- 25 · Recibe 640x480 y guarda el brillo de cada bloque de 2x2 píxeles (320x240)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- La cámara envía dos bytes por píxel: brillo (Y) y color. Solo se usa el brillo. Promediar
-- cuatro píxeles en cada punto reduce el ruido del sensor.

entity captura is
    port (
        clk         : in  std_logic;                       -- 100 MHz
        pclk        : in  std_logic;                       -- reloj que entrega la cámara
        vsync, href : in  std_logic;
        d           : in  std_logic_vector(7 downto 0);
        cambiar     : in  std_logic;                       -- '1' toma el otro byte de cada píxel
        escribir    : out std_logic;
        direccion   : out unsigned(16 downto 0);
        columna     : out unsigned(8 downto 0);
        gris        : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of captura is
    type linea_t is array (0 to 511) of unsigned(8 downto 0);
    signal linea            : linea_t;                     -- sumas de la fila par
    signal hay, vs, hr      : std_logic;
    signal dato             : std_logic_vector(7 downto 0);
    signal vs_a, hr_a       : std_logic := '0';
    signal segundo          : std_logic := '0';
    signal col, fila        : unsigned(9 downto 0) := (others => '0');
    signal base             : unsigned(16 downto 0) := (others => '0');   -- inicio de la fila guardada
    signal primero          : unsigned(7 downto 0) := (others => '0');
    signal previa, par      : unsigned(8 downto 0) := (others => '0');
    signal col_p            : unsigned(8 downto 0) := (others => '0');
    signal listo_par        : std_logic := '0';
begin
    u_muestreo : entity work.muestreo
        port map (clk => clk, pclk => pclk, vsync => vsync, href => href, d => d,
                  hay => hay, vs => vs, hr => hr, dato => dato);

    process (clk)
    begin
        if rising_edge(clk) then
            listo_par <= '0';
            if hay = '1' then                              -- llegó un byte
                vs_a <= vs;  hr_a <= hr;
                if vs = '1' and vs_a = '0' then            -- cuadro nuevo
                    fila <= (others => '0');
                    base <= (others => '0');
                elsif hr = '0' and hr_a = '1' then         -- terminó una línea
                    fila <= fila + 1;
                    if fila(0) = '1' then
                        base <= base + 320;
                    end if;
                end if;
                if hr = '0' then
                    col     <= (others => '0');
                    segundo <= '0';
                else
                    segundo <= not segundo;
                    if segundo = cambiar then              -- este byte es el brillo
                        col     <= col + 1;
                        primero <= unsigned(dato);
                        if col(0) = '1' and col < 640 and fila < 480 then
                            par       <= resize(primero, 9) + unsigned(dato);
                            col_p     <= col(9 downto 1);
                            listo_par <= '1';
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;

    -- Fila par: guarda la suma de dos píxeles. Fila impar: suma los otros dos y divide entre 4
    process (clk)
    begin
        if rising_edge(clk) then
            if listo_par = '1' and fila(0) = '0' then
                linea(to_integer(col_p)) <= par;
            end if;
        end if;
    end process;

    process (clk)
        variable total : unsigned(9 downto 0);
    begin
        if rising_edge(clk) then
            previa   <= linea(to_integer(col(9 downto 1)));
            escribir <= '0';
            if listo_par = '1' and fila(0) = '1' then
                total     := resize(previa, 10) + par;
                gris      <= std_logic_vector(total(9 downto 2));
                direccion <= base + col_p;
                columna   <= col_p;
                escribir  <= '1';
            end if;
        end if;
    end process;
end architecture;
