-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 22 · Display de 4 dígitos: recibe los segmentos ya armados
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity display is
    generic (CICLOS_REFRESCO : positive);             -- tiempo de cada dígito
    port (
        clk    : in  std_logic;
        patron : in  std_logic_vector(31 downto 0);   -- 4 x (punto G F E D C B A), DIG1 arriba
        seg    : out std_logic_vector(7 downto 0);
        dig    : out std_logic_vector(3 downto 0)     -- (0) = DIG1, el de la izquierda
    );
end entity;

architecture estructural of display is
    signal refresco : std_logic;
    signal turno    : std_logic_vector(3 downto 0) := "0001";
begin
    u_refresco : entity work.divisor
        generic map (CICLOS => CICLOS_REFRESCO)
        port map (clk => clk, pulso => refresco);

    process (clk)
    begin
        if rising_edge(clk) then
            if refresco = '1' then
                turno <= turno(2 downto 0) & turno(3);
            end if;
        end if;
    end process;

    with turno select seg <=
        patron(31 downto 24) when "0001",
        patron(23 downto 16) when "0010",
        patron(15 downto 8)  when "0100",
        patron(7 downto 0)   when others;

    dig <= turno;
end architecture;
