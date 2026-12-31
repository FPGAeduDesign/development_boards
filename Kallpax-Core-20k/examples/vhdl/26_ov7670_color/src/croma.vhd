-- FPGAeduDesign · Kallpax Core-20k
-- 26 · Promedia el color de cada bloque de 8x8 píxeles (80x60 bloques)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- El ojo distingue mucho mejor el brillo que el color, así que el color se guarda con menos detalle,
-- como en una foto JPEG. En cada bloque hay 32 muestras de Cb y 32 de Cr: 4 por línea, en 8 líneas.

entity croma is
    port (
        clk       : in  std_logic;
        muestra   : in  std_logic;                         -- llegó un byte de color
        rojo      : in  std_logic;                         -- '0' es Cb (azul), '1' es Cr (rojo)
        dato      : in  std_logic_vector(7 downto 0);
        col, fila : in  unsigned(9 downto 0);              -- píxel al que pertenece
        escribir  : out std_logic;
        direccion : out unsigned(12 downto 0);
        cbcr      : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of croma is
    type sumas_t is array (0 to 127) of unsigned(25 downto 0);
    signal sumas          : sumas_t := (others => (others => '0'));    -- lo reunido en las líneas de arriba
    attribute ram_style : string;
    attribute ram_style of sumas : signal is "distributed";              -- pequeña: va en LUT, no en BSRAM
    signal previa         : unsigned(25 downto 0) := (others => '0');
    signal sb, sr         : unsigned(9 downto 0) := (others => '0');
    signal bloque         : unsigned(6 downto 0) := (others => '0');
    signal lin            : unsigned(8 downto 0) := (others => '0');
    signal fin, fin2      : std_logic := '0';
    signal tb, tr         : unsigned(12 downto 0);
    signal guarda         : std_logic;
begin
    process (clk)
        variable ab, ar : unsigned(9 downto 0);
    begin
        if rising_edge(clk) then
            fin  <= '0';
            fin2 <= fin;
            if muestra = '1' and col < 640 and fila < 480 then
                ab := sb;  ar := sr;
                if col(2 downto 1) = "00" then             -- primera muestra del bloque en esta línea
                    if rojo = '0' then ab := (others => '0'); else ar := (others => '0'); end if;
                end if;
                if rojo = '0' then
                    sb <= ab + unsigned(dato);
                else
                    sr <= ar + unsigned(dato);
                    if col(2 downto 1) = "11" then
                        bloque <= col(9 downto 3);
                        lin    <= fila(8 downto 0);
                        fin    <= '1';
                    end if;
                end if;
            end if;
        end if;
    end process;

    tb <= resize(sb, 13) when lin(2 downto 0) = 0 else previa(25 downto 13) + sb;
    tr <= resize(sr, 13) when lin(2 downto 0) = 0 else previa(12 downto 0) + sr;
    guarda <= fin2;

    process (clk)
    begin
        if rising_edge(clk) then
            if guarda = '1' then
                sumas(to_integer(bloque)) <= tb & tr;
            end if;
            previa <= sumas(to_integer(bloque));
        end if;
    end process;

    -- Al terminar la octava línea divide entre 32 y guarda: dirección = (fila / 8) x 80 + bloque
    process (clk)
        variable f : unsigned(12 downto 0);
    begin
        if rising_edge(clk) then
            f := resize(lin(8 downto 3), 13);
            escribir  <= '0';
            if fin2 = '1' and lin(2 downto 0) = 7 then
                escribir  <= '1';
                direccion <= shift_left(f, 6) + shift_left(f, 4) + bloque;
                cbcr      <= std_logic_vector(tb(12 downto 5)) & std_logic_vector(tr(12 downto 5));
            end if;
        end if;
    end process;
end architecture;
