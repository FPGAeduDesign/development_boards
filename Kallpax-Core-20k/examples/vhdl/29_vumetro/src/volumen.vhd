-- FPGAeduDesign · Kallpax Core-20k
-- 29 · Volumen: multiplica por 1, 2, 4 u 8 y recorta lo que pasa del límite
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity volumen is
    generic (LIMITE : positive := 8000);               -- cuida el parlante (máximo posible: 32767)
    port (
        clk     : in  std_logic;
        nivel   : in  std_logic_vector(1 downto 0);    -- 0 a 3: por 1, 2, 4 u 8
        entrada : in  signed(15 downto 0);
        salida  : out signed(15 downto 0)
    );
end entity;

architecture rtl of volumen is
    signal fuerte : signed(18 downto 0) := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            fuerte <= shift_left(resize(entrada, 19), to_integer(unsigned(nivel)));
            if fuerte > LIMITE then
                salida <= to_signed(LIMITE, 16);
            elsif fuerte < -LIMITE then
                salida <= to_signed(-LIMITE, 16);
            else
                salida <= resize(fuerte, 16);
            end if;
        end if;
    end process;
end architecture;
