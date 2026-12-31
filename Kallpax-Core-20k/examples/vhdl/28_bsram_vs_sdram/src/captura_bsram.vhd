-- FPGAeduDesign · Kallpax Core-20k
-- 28 · Captura para la BSRAM: de cada 4x4 píxeles guarda uno (160x120)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- El brillo y Cb vienen en la columna par y Cr en la siguiente: se juntan en 24 bits.

entity captura_bsram is
    port (
        clk       : in  std_logic;
        entra     : in  std_logic;
        columna   : in  unsigned(9 downto 0);
        fila      : in  unsigned(8 downto 0);
        y, c      : in  std_logic_vector(7 downto 0);
        escribir  : out std_logic := '0';
        direccion : out unsigned(14 downto 0);
        punto     : out std_logic_vector(23 downto 0)      -- Y, Cb, Cr
    );
end entity;

architecture rtl of captura_bsram is
    signal primero : std_logic_vector(15 downto 0) := (others => '0');
begin
    process (clk)
        variable f : unsigned(14 downto 0);
    begin
        if rising_edge(clk) then
            escribir <= '0';
            if entra = '1' and fila(1 downto 0) = 0 then
                if columna(1 downto 0) = 0 then
                    primero <= y & c;
                elsif columna(1 downto 0) = 1 then
                    f         := resize(fila(8 downto 2), 15);
                    direccion <= shift_left(f, 7) + shift_left(f, 5) + columna(9 downto 2);  -- fila x 160 + columna
                    punto     <= primero & c;
                    escribir  <= '1';
                end if;
            end if;
        end if;
    end process;
end architecture;
