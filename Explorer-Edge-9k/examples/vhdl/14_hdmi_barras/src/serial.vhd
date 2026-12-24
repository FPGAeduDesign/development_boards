-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 14 · Serializador 10:1 y salida diferencial (propio de Gowin)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity serial is
    port (
        serie, pixel, rst : in  std_logic;
        dato              : in  std_logic_vector(9 downto 0);  -- sale primero el bit 0
        p, n              : out std_logic
    );
end entity;

architecture gowin of serial is
    component OSER10
        port (
            D0, D1, D2, D3, D4, D5, D6, D7, D8, D9 : in std_logic;
            PCLK, FCLK, RESET : in std_logic;
            Q : out std_logic);
    end component;

    component ELVDS_OBUF
        port (I : in std_logic; O, OB : out std_logic);
    end component;

    signal q : std_logic;
begin
    u_oser : OSER10
        port map (D0 => dato(0), D1 => dato(1), D2 => dato(2), D3 => dato(3), D4 => dato(4), D5 => dato(5), D6 => dato(6), D7 => dato(7), D8 => dato(8), D9 => dato(9),
                  PCLK => pixel, FCLK => serie, RESET => rst, Q => q);

    u_salida : ELVDS_OBUF
        port map (I => q, O => p, OB => n);
end architecture;
