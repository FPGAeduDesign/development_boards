-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 24 · Relojes de video (propio de Gowin): 126 MHz para serie y 25,2 MHz de píxel
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity reloj is
    port (
        clk    : in  std_logic;    -- 27 MHz
        serie  : out std_logic;    -- 126 MHz = 27 x 14 / 3
        pixel  : out std_logic;    -- serie / 5
        estable : out std_logic    -- '1' cuando el PLL ya se enganchó
    );
end entity;

architecture gowin of reloj is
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

    component CLKDIV
        generic (DIV_MODE : string);
        port (HCLKIN, RESETN, CALIB : in std_logic; CLKOUT : out std_logic);
    end component;

    signal rapido, enganchado : std_logic;
begin
    u_pll : rPLL
        generic map (FCLKIN => "27", IDIV_SEL => 2, FBDIV_SEL => 13, ODIV_SEL => 4,
                     DEVICE => "GW1NR-9")
        port map (
            CLKIN => clk, CLKFB => '0', RESET => '0', RESET_P => '0',
            FBDSEL => "000000", IDSEL => "000000", ODSEL => "000000",
            PSDA => "0000", DUTYDA => "0000", FDLY => "0000",
            CLKOUT => rapido, LOCK => enganchado, CLKOUTP => open, CLKOUTD => open, CLKOUTD3 => open);

    u_div : CLKDIV
        generic map (DIV_MODE => "5")
        port map (HCLKIN => rapido, RESETN => enganchado, CALIB => '0', CLKOUT => pixel);

    serie   <= rapido;
    estable <= enganchado;
end architecture;
