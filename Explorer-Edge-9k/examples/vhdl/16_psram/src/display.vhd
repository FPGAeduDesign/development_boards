-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 16 · Display hexadecimal de 4 dígitos, por turnos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity display is
    generic (CICLOS_REFRESCO : positive);             -- tiempo de cada dígito
    port (
        clk : in  std_logic;
        num : in  std_logic_vector(15 downto 0);      -- cuatro cifras hexadecimales
        seg : out std_logic_vector(7 downto 0);
        dig : out std_logic_vector(3 downto 0)        -- (0) = DIG1, el de la izquierda
    );
end entity;

architecture estructural of display is
    signal refresco : std_logic;
    signal turno    : std_logic_vector(3 downto 0) := "0001";
    signal actual   : std_logic_vector(3 downto 0);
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

    with turno select actual <=
        num(15 downto 12) when "0001",
        num(11 downto 8)  when "0010",
        num(7 downto 4)   when "0100",
        num(3 downto 0)   when others;

    u_deco : entity work.deco7seg
        port map (num => actual, seg => seg);

    dig <= turno;
end architecture;
