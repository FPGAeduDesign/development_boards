-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 24 · Reloj de la PSRAM y de la cámara (propio de Gowin): 54 MHz = 27 x 2
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity reloj_mem is
    port (
        clk : in  std_logic;    -- 27 MHz
        mem : out std_logic     -- 54 MHz
    );
end entity;

architecture gowin of reloj_mem is
    component rPLL
        generic (
            FCLKIN : string; IDIV_SEL : integer; FBDIV_SEL : integer; ODIV_SEL : integer;
            DEVICE : string);
        port (
            CLKIN, CLKFB, RESET, RESET_P : in std_logic;
            FBDSEL, IDSEL, ODSEL : in std_logic_vector(5 downto 0);
            PSDA, DUTYDA, FDLY   : in std_logic_vector(3 downto 0);
            CLKOUT, LOCK, CLKOUTP, CLKOUTD, CLKOUTD3 : out std_logic);
    end component;

begin
    u_pll : rPLL
        generic map (FCLKIN => "27", IDIV_SEL => 0, FBDIV_SEL => 1, ODIV_SEL => 8,
                     DEVICE => "GW1NR-9")
        port map (
            CLKIN => clk, CLKFB => '0', RESET => '0', RESET_P => '0',
            FBDSEL => "000000", IDSEL => "000000", ODSEL => "000000",
            PSDA => "0000", DUTYDA => "0000", FDLY => "0000",
            CLKOUT => mem, LOCK => open, CLKOUTP => open, CLKOUTD => open, CLKOUTD3 => open);
end architecture;
