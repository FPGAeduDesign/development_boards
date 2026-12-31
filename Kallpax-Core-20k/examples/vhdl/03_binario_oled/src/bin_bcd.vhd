-- FPGAeduDesign · Kallpax Core-20k
-- 03 · Pasa un número de 8 bits a tres cifras decimales (sumar 3 y desplazar)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bin_bcd is
    port (
        clk : in  std_logic;
        bin : in  std_logic_vector(7 downto 0);
        bcd : out std_logic_vector(11 downto 0)        -- centenas, decenas, unidades
    );
end entity;

architecture rtl of bin_bcd is
    signal resto : std_logic_vector(7 downto 0) := x"00";
    signal acum  : unsigned(11 downto 0) := (others => '0');
    signal paso  : natural range 0 to 8 := 8;
    signal listo : std_logic_vector(11 downto 0) := (others => '0');
begin
    bcd <= listo;
    process (clk)
        variable t : unsigned(11 downto 0);
    begin
        if rising_edge(clk) then
            if paso = 8 then                           -- terminado: publicar y volver a empezar
                listo <= std_logic_vector(acum);
                acum  <= (others => '0');
                resto <= bin;
                paso  <= 0;
            else
                t := acum;
                for i in 0 to 2 loop                   -- toda cifra de 5 o más suma 3
                    if t(4 * i + 3 downto 4 * i) >= 5 then
                        t(4 * i + 3 downto 4 * i) := t(4 * i + 3 downto 4 * i) + 3;
                    end if;
                end loop;
                acum  <= t(10 downto 0) & resto(7);    -- y entra el siguiente bit
                resto <= resto(6 downto 0) & '0';
                paso  <= paso + 1;
            end if;
        end if;
    end process;
end architecture;
