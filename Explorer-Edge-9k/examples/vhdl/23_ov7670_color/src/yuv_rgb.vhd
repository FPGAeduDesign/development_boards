-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 23 · Convierte brillo y color (Y, Cb, Cr) a RGB565 con sumas y desplazamientos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- R = Y + 1,375 Cr    G = Y - 0,3125 Cb - 0,6875 Cr    B = Y + 1,75 Cb    (Cb y Cr centrados en 128)
entity yuv_rgb is
    port (
        clk       : in  std_logic;
        y, cb, cr : in  std_logic_vector(7 downto 0);
        rgb       : out std_logic_vector(15 downto 0)          -- dos ciclos después
    );
end entity;

architecture rtl of yuv_rgb is
    signal luz, mas_r, menos_g, mas_b : signed(10 downto 0) := (others => '0');

    function limita(v : signed(10 downto 0)) return std_logic_vector is
    begin
        if v < 0 then
            return x"00";
        elsif v > 255 then
            return x"FF";
        else
            return std_logic_vector(v(7 downto 0));
        end if;
    end function;
begin
    process (clk)
        variable u, v    : signed(10 downto 0);
        variable r, g, b : std_logic_vector(7 downto 0);
    begin
        if rising_edge(clk) then
            u := signed(resize(unsigned(cb), 11)) - 128;
            v := signed(resize(unsigned(cr), 11)) - 128;
            luz     <= signed(resize(unsigned(y), 11));
            mas_r   <= v + shift_right(v, 2) + shift_right(v, 3);
            menos_g <= shift_right(u, 2) + shift_right(u, 4) + shift_right(v, 1) + shift_right(v, 3) + shift_right(v, 4);
            mas_b   <= u + shift_right(u, 1) + shift_right(u, 2);

            r := limita(luz + mas_r);
            g := limita(luz - menos_g);
            b := limita(luz + mas_b);
            rgb <= r(7 downto 3) & g(7 downto 2) & b(7 downto 3);
        end if;
    end process;
end architecture;
