-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 06 · Un dígito decimal (BCD) que sube o baja
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity bcd is
    port (
        clk     : in  std_logic;
        rst     : in  std_logic;
        hab     : in  std_logic;                     -- cuenta cuando vale '1'
        baja    : in  std_logic;                     -- '0' sube, '1' baja
        valor   : out natural range 0 to 9;
        acarreo : out std_logic                      -- habilita el dígito siguiente
    );
end entity;

architecture rtl of bcd is
    signal q    : natural range 0 to 9 := 0;
    signal tope : natural range 0 to 9;
begin
    tope <= 0 when baja = '1' else 9;

    process (clk, rst)
    begin
        if rst = '1' then
            q <= 0;
        elsif rising_edge(clk) then
            if hab = '1' then
                if q = tope then
                    q <= 9 - tope;                   -- vuelve al otro extremo
                elsif baja = '1' then
                    q <= q - 1;
                else
                    q <= q + 1;
                end if;
            end if;
        end if;
    end process;

    valor   <= q;
    acarreo <= hab when q = tope else '0';
end architecture;
