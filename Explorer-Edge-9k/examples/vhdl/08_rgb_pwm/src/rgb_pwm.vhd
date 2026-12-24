-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 08 · LED RGB con PWM (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity rgb_pwm is
    generic (CICLOS_NIVEL : positive := CLK_HZ / 256);  -- 256 niveles en 1 s
    port (
        clk : in  std_logic;
        rst : in  std_logic;                       -- SW1
        rgb : out std_logic_vector(2 downto 0)     -- (0) rojo, (1) verde, (2) azul
    );
end entity;

architecture estructural of rgb_pwm is
    signal nivel : natural range 0 to 255;
    signal color : std_logic_vector(2 downto 0);
    signal luz   : std_logic;
begin
    u_rampa : entity work.rampa
        generic map (CICLOS_NIVEL => CICLOS_NIVEL)
        port map (clk => clk, rst => rst, nivel => nivel, color => color);

    u_pwm : entity work.pwm
        port map (clk => clk, rst => rst, nivel => nivel, salida => luz);

    rgb <= color when luz = '1' else "000";
end architecture;
