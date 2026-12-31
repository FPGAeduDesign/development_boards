-- FPGAeduDesign · Kallpax Core-20k
-- 29 · Promedio: junta 6 muestras en una de 8 bits para enviarla a la PC
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity promedio is
    port (
        clk     : in  std_logic;
        nueva   : in  std_logic;
        muestra : in  signed(15 downto 0);
        enviar  : out std_logic;                       -- 48 828 / 6 = 8138 veces por segundo
        audio   : out std_logic_vector(7 downto 0)     -- sin signo: 128 = silencio
    );
end entity;

architecture rtl of promedio is
    signal suma  : signed(18 downto 0) := (others => '0');
    signal total : signed(18 downto 0) := (others => '0');
    signal turno : natural range 0 to 5 := 0;
    signal listo : std_logic := '0';
begin
    process (clk)
        variable alto : signed(7 downto 0);
    begin
        if rising_edge(clk) then
            listo  <= '0';
            enviar <= listo;
            if nueva = '1' then
                if turno = 5 then
                    turno <= 0;
                    total <= suma + muestra;
                    suma  <= (others => '0');
                    listo <= '1';
                else
                    turno <= turno + 1;
                    suma  <= suma + muestra;
                end if;
            end if;
            if listo = '1' then                        -- entre 8 es un desplazamiento: suena algo más bajo
                alto  := total(18 downto 11);
                audio <= not alto(7) & std_logic_vector(alto(6 downto 0));
            end if;
        end if;
    end process;
end architecture;
