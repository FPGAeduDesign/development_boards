-- FPGAeduDesign · Kallpax Core-20k
-- 28 · Pide a la SDRAM la línea siguiente mientras se muestra la actual
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pantalla is
    port (
        clk     : in  std_logic;                           -- reloj de píxel
        x       : in  natural range 0 to 799;
        y       : in  natural range 0 to 524;
        aviso   : out std_logic;                           -- cambia de valor con cada pedido
        linea   : out unsigned(8 downto 0) := (others => '0');
        dir     : out unsigned(9 downto 0);                -- palabra que toca mostrar
        palabra : in  std_logic_vector(31 downto 0);
        brillo  : out std_logic_vector(7 downto 0);        -- un ciclo después de x, y
        cbcr    : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of pantalla is
    signal cambia, impar, en_cero : std_logic := '0';
begin
    dir <= to_unsigned(y, 10)(0) & to_unsigned(x, 10)(9 downto 1);

    process (clk)
    begin
        if rising_edge(clk) then
            impar <= to_unsigned(x, 10)(0);
            if x = 0 then
                en_cero <= '1';
            else
                en_cero <= '0';
            end if;
            if x = 0 and en_cero = '0' and (y < 479 or y = 524) then
                cambia <= not cambia;
                if y = 524 then
                    linea <= (others => '0');
                else
                    linea <= to_unsigned(y + 1, 9);
                end if;
            end if;
        end if;
    end process;
    aviso  <= cambia;

    -- Los dos píxeles de la palabra comparten el color
    brillo <= palabra(31 downto 24) when impar = '0' else palabra(15 downto 8);
    cbcr   <= palabra(23 downto 16) & palabra(7 downto 0);
end architecture;
