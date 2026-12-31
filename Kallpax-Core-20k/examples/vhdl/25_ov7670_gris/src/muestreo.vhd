-- FPGAeduDesign · Kallpax Core-20k
-- 25 · Lee la cámara muestreándola con el reloj de 100 MHz
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

-- El PCLK de la cámara no se usa como reloj, para que todo el diseño trabaje con uno solo: se
-- mira con el de 100 MHz (8 muestras por byte) y, al verlo subir, se entrega el byte.

library ieee;
use ieee.std_logic_1164.all;

entity muestreo is
    port (
        clk               : in  std_logic;                     -- 100 MHz
        pclk, vsync, href : in  std_logic;                     -- de la cámara
        d                 : in  std_logic_vector(7 downto 0);
        hay               : out std_logic;                     -- '1' un ciclo por cada byte
        vs, hr            : out std_logic;                     -- valen junto con ese byte
        dato              : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of muestreo is
    subtype muestra_t is std_logic_vector(10 downto 0);        -- pclk, vsync, href, d
    signal a, b, c : muestra_t := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            a <= pclk & vsync & href & d;                      -- dos registros para sincronizar
            b <= a;
            c <= b;
            hay <= '0';
            if c(10) = '0' and b(10) = '1' then                -- PCLK acaba de subir
                hay  <= '1';
                vs   <= b(9);
                hr   <= b(8);
                dato <= b(7 downto 0);
            end if;
        end if;
    end process;
end architecture;
