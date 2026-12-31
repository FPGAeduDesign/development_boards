-- FPGAeduDesign · Kallpax Core-20k
-- 27 · Convierte brillo y color (Y, Cb, Cr) en rojo, verde y azul. Tarda 2 ciclos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- R = Y + 1.402 (Cr - 128)
-- G = Y - 0.344 (Cb - 128) - 0.714 (Cr - 128)
-- B = Y + 1.772 (Cb - 128)
-- Los factores van multiplicados por 64 y al final se divide entre 64.

entity a_rgb is
    port (
        clk     : in  std_logic;
        color   : in  std_logic;                           -- '0' deja solo el brillo
        y       : in  std_logic_vector(7 downto 0);
        cbcr    : in  std_logic_vector(15 downto 0);
        r, g, b : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of a_rgb is
    signal y1         : unsigned(7 downto 0) := (others => '0');
    signal pr, pg, pb : signed(16 downto 0) := (others => '0');

    function limita(brillo : unsigned(7 downto 0); p : signed(16 downto 0)) return std_logic_vector is
        variable s : signed(16 downto 0);
    begin
        s := signed(resize(brillo, 17)) + shift_right(p + 32, 6);
        if s < 0 then
            return x"00";
        elsif s > 255 then
            return x"FF";
        else
            return std_logic_vector(s(7 downto 0));
        end if;
    end function;
begin
    process (clk)
        variable u, v : signed(8 downto 0);
    begin
        if rising_edge(clk) then
            u := signed(resize(unsigned(cbcr(15 downto 8)), 9)) - 128;
            v := signed(resize(unsigned(cbcr(7 downto 0)), 9)) - 128;
            if color = '0' then
                u := (others => '0');
                v := (others => '0');
            end if;
            y1 <= unsigned(y);
            pr <= resize(v * to_signed(90, 8), 17);
            pg <= resize(-(u * to_signed(22, 8)) - (v * to_signed(46, 8)), 17);
            pb <= resize(u * to_signed(113, 8), 17);
            r  <= limita(y1, pr);
            g  <= limita(y1, pg);
            b  <= limita(y1, pb);
        end if;
    end process;
end architecture;
