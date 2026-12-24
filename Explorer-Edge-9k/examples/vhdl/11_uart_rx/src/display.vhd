-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 11 · Display de 4 dígitos: enciende un dígito a la vez, por turnos
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity display is
    generic (CICLOS_REFRESCO : positive);             -- tiempo de cada dígito
    port (
        clk            : in  std_logic;
        um, ce, de, un : in  natural range 0 to 9;    -- millares a unidades
        seg            : out std_logic_vector(7 downto 0);
        dig            : out std_logic_vector(3 downto 0)  -- (0) = DIG1, el de la izquierda
    );
end entity;

architecture estructural of display is
    signal refresco : std_logic;
    signal turno    : std_logic_vector(3 downto 0) := "0001";
    signal actual   : natural range 0 to 9;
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
        um when "0001",
        ce when "0010",
        de when "0100",
        un when others;

    u_deco : entity work.deco7seg
        port map (valor => actual, seg => seg);

    dig <= turno;
end architecture;
