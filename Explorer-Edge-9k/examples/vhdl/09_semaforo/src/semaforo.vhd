-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 09 · Semáforo con botón de peatón (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity semaforo is
    generic (CICLOS_SEG : positive := CLK_HZ);     -- 1 s
    port (
        clk    : in  std_logic;
        peaton : in  std_logic;                     -- SW1
        rgb    : out std_logic_vector(2 downto 0);  -- (0) rojo, (1) verde, (2) azul
        seg    : out std_logic_vector(7 downto 0);
        dig    : out std_logic_vector(3 downto 0)   -- (3) = DIG4, el de la derecha
    );
end entity;

architecture estructural of semaforo is
    signal seg1   : std_logic;
    signal pide   : std_logic_vector(1 downto 0) := "00";  -- sincroniza el pulsador
    signal quedan : natural range 0 to 9;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            pide <= pide(0) & peaton;
        end if;
    end process;

    u_divisor : entity work.divisor
        generic map (CICLOS => CICLOS_SEG)
        port map (clk => clk, pulso => seg1);

    u_control : entity work.control
        port map (clk => clk, seg1 => seg1, peaton => pide(1), rgb => rgb, quedan => quedan);

    u_deco : entity work.deco7seg
        port map (valor => quedan, seg => seg);

    dig <= "1000";                                  -- segundos que faltan
end architecture;
