-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 24 · Lee la cámara muestreándola con el reloj de 54 MHz
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

-- El PCLK de la cámara entra por un pin que no es de reloj: usarlo como reloj falla según cómo
-- quede repartido en la FPGA. Aquí se mira en los dos flancos de 54 MHz (4 muestras por cada
-- byte de la cámara) y, al verlo subir, se entrega el byte.
library ieee;
use ieee.std_logic_1164.all;

entity muestreo is
    port (
        clk               : in  std_logic;                     -- 54 MHz
        pclk, vsync, href : in  std_logic;                     -- de la cámara
        d                 : in  std_logic_vector(7 downto 0);
        hay               : out std_logic;                     -- '1' un ciclo por cada byte
        vs, hr            : out std_logic;                     -- valen junto con ese byte
        dato              : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of muestreo is
    subtype muestra_t is std_logic_vector(10 downto 0);        -- pclk, vsync, href, d
    signal baja, a, b, c, m, n : muestra_t := (others => '0');
begin
    process (clk)
    begin
        if falling_edge(clk) then
            baja <= pclk & vsync & href & d;                   -- muestra a medio ciclo
        end if;
    end process;

    process (clk)
        variable elegida : muestra_t;
        variable subio   : boolean;
    begin
        if rising_edge(clk) then
            a <= pclk & vsync & href & d;
            b <= a;  c <= b;                                   -- en orden: c, n, b
            m <= baja;  n <= m;

            subio   := true;
            elegida := b;
            if c(10) = '0' and n(10) = '1' then elegida := n;
            elsif n(10) = '0' and b(10) = '1' then elegida := b;
            else subio := false;
            end if;

            hay <= '0';
            if subio then
                hay  <= '1';
                vs   <= elegida(9);
                hr   <= elegida(8);
                dato <= elegida(7 downto 0);
            end if;
        end if;
    end process;
end architecture;
