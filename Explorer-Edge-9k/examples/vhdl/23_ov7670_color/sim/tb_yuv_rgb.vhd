-- 23 · Banco de pruebas: la conversión a RGB se compara con la fórmula exacta

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_yuv_rgb is
end entity;

architecture sim of tb_yuv_rgb is
    signal clk       : std_logic := '0';
    signal y, cb, cr : std_logic_vector(7 downto 0) := x"00";
    signal rgb       : std_logic_vector(15 downto 0);
begin
    uut : entity work.yuv_rgb port map (clk => clk, y => y, cb => cb, cr => cr, rgb => rgb);

    process
        procedure revisa (sale : std_logic_vector; ideal : real) is
            constant v : real := real(to_integer(unsigned(sale)) * 2 ** (8 - sale'length));
            constant e : real := realmin(255.0, realmax(0.0, ideal));
        begin
            assert abs (v - e) <= 12.0 report "Color equivocado" severity failure;
        end procedure;
        variable l, u, v : real;
    begin
        for a in 0 to 15 loop
            for b in 0 to 15 loop
                for c in 0 to 15 loop
                    y  <= std_logic_vector(to_unsigned(a * 17, 8));
                    cb <= std_logic_vector(to_unsigned(b * 17, 8));
                    cr <= std_logic_vector(to_unsigned(c * 17, 8));
                    for i in 1 to 2 loop                       -- tarda dos ciclos
                        wait for 5 ns;  clk <= '1';  wait for 5 ns;  clk <= '0';
                    end loop;
                    l := real(a * 17);  u := real(b * 17 - 128);  v := real(c * 17 - 128);
                    revisa(rgb(15 downto 11), l + 1.375 * v);
                    revisa(rgb(10 downto 5), l - 0.3125 * u - 0.6875 * v);
                    revisa(rgb(4 downto 0), l + 1.75 * u);
                end loop;
            end loop;
        end loop;
        report "Conversión correcta";
        wait;
    end process;
end architecture;
