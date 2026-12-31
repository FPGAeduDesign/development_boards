-- FPGAeduDesign · Kallpax Core-20k
-- 09 · Semáforo con pulsador de peatón (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity semaforo is
    generic (
        CICLOS_SEG      : positive := CLK_HZ;          -- 1 s
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;
        btn                : in    std_logic;          -- S1: el peatón pide paso
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0)  -- LD1-LD3 autos; LD7-LD8 peatón
    );
end entity;

architecture estructural of semaforo is
    signal seg1   : std_logic;
    signal pide   : std_logic_vector(1 downto 0) := "00";  -- sincroniza el pulsador
    signal luces  : std_logic_vector(2 downto 0);
    signal quedan : natural range 0 to 9;
    signal x    : unsigned(6 downto 0);
    signal pag  : unsigned(2 downto 0);
    signal col  : natural range 0 to 7;
    signal car  : character;
    signal px   : std_logic_vector(7 downto 0);
begin
    process (clk)
    begin
        if rising_edge(clk) then
            pide <= pide(0) & btn;
        end if;
    end process;

    u_divisor : entity work.divisor generic map (CICLOS => CICLOS_SEG)
        port map (clk => clk, pulso => seg1);
    u_control : entity work.control
        port map (clk => clk, seg1 => seg1, peaton => pide(1), luces => luces, quedan => quedan);

    led(2 downto 0) <= luces;                          -- LD1 rojo, LD2 amarillo, LD3 verde
    led(5 downto 3) <= "000";
    led(6)          <= not luces(0);                   -- LD7: peatón, espere
    led(7)          <= luces(0);                       -- LD8: peatón, cruce

    u_textos : entity work.textos port map (clk => clk, x => x, pag => pag, luces => luces, quedan => quedan, car => car, col => col);
    u_oled : entity work.oled generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => clk, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);
    u_letras : entity work.letras port map (clk => clk, car => car, col => col, px => px);
end architecture;
