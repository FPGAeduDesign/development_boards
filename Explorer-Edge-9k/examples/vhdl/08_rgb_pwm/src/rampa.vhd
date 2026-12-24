-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 08 · Rampa: sube el brillo y, al llegar al máximo, pasa al siguiente color
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity rampa is
    generic (CICLOS_NIVEL : positive);
    port (
        clk   : in  std_logic;
        rst   : in  std_logic;
        nivel : out natural range 0 to 255;
        color : out std_logic_vector(2 downto 0)  -- uno solo activo: B G R
    );
end entity;

architecture rtl of rampa is
    signal tiempo : natural range 0 to CICLOS_NIVEL - 1 := 0;
    signal brillo : natural range 0 to 255 := 0;
    signal turno  : std_logic_vector(2 downto 0) := "001";
begin
    process (clk, rst)
    begin
        if rst = '1' then
            tiempo <= 0;
            brillo <= 0;
            turno  <= "001";  -- empieza en rojo
        elsif rising_edge(clk) then
            if tiempo /= CICLOS_NIVEL - 1 then
                tiempo <= tiempo + 1;
            else
                tiempo <= 0;
                if brillo /= 255 then
                    brillo <= brillo + 1;
                else
                    brillo <= 0;
                    turno  <= turno(1 downto 0) & turno(2);
                end if;
            end if;
        end if;
    end process;

    nivel <= brillo;
    color <= turno;
end architecture;
