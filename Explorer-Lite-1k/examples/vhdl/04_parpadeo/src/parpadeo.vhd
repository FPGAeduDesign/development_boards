-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 04 · Parpadeo: LED4 cambia cada medio segundo (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity parpadeo is
    generic (CICLOS_CAMBIO : positive := CLK_HZ / 2);  -- 0,5 s
    port (
        clk : in  std_logic;
        led : out std_logic                            -- LED4
    );
end entity;

architecture estructural of parpadeo is
    signal pulso  : std_logic;
    signal estado : std_logic := '0';
begin
    u_divisor : entity work.divisor
        generic map (CICLOS => CICLOS_CAMBIO)
        port map (clk => clk, pulso => pulso);

    process (clk)
    begin
        if rising_edge(clk) then
            if pulso = '1' then
                estado <= not estado;
            end if;
        end if;
    end process;

    led <= estado;
end architecture;
