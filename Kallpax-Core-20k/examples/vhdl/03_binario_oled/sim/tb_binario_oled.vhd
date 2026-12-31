-- FPGAeduDesign · Kallpax Core-20k
-- 03 · Banco de pruebas: la conversión a decimal de los 256 valores
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_binario_oled is
end entity;

architecture sim of tb_binario_oled is
    signal clk : std_logic := '0';
    signal bin : std_logic_vector(7 downto 0) := x"00";
    signal bcd : std_logic_vector(11 downto 0);
    signal fin : boolean := false;
begin
    clk <= not clk after 5 ns when not fin else '0';
    uut : entity work.bin_bcd port map (clk => clk, bin => bin, bcd => bcd);
    process
    begin
        for n in 0 to 255 loop
            bin <= std_logic_vector(to_unsigned(n, 8));
            wait for 250 ns;
            assert to_integer(unsigned(bcd(11 downto 8))) * 100 + to_integer(unsigned(bcd(7 downto 4))) * 10
                   + to_integer(unsigned(bcd(3 downto 0))) = n report "falla en " & integer'image(n) severity failure;
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
