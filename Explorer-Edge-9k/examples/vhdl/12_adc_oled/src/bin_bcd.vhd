-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 12 · Binario a cuatro dígitos decimales (suma 3 y desplaza)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bin_bcd is
    port (
        clk     : in  std_logic;
        empezar : in  std_logic;
        num     : in  unsigned(11 downto 0);
        bcd     : out unsigned(15 downto 0)            -- millares ... unidades
    );
end entity;

architecture rtl of bin_bcd is
    signal resto  : unsigned(11 downto 0) := (others => '0');
    signal trabajo : unsigned(15 downto 0) := (others => '0');
    signal quedan : natural range 0 to 12 := 0;
    signal final  : unsigned(15 downto 0) := (others => '0');
begin
    process (clk)
        variable v : unsigned(15 downto 0);
    begin
        if rising_edge(clk) then
            if empezar = '1' then
                resto   <= num;
                trabajo <= (others => '0');
                quedan  <= 12;
            elsif quedan /= 0 then
                v := trabajo;
                for i in 0 to 3 loop
                    if v(4 * i + 3 downto 4 * i) >= 5 then
                        v(4 * i + 3 downto 4 * i) := v(4 * i + 3 downto 4 * i) + 3;
                    end if;
                end loop;
                v       := v(14 downto 0) & resto(11);
                trabajo <= v;
                resto   <= resto(10 downto 0) & '0';
                quedan  <= quedan - 1;
                if quedan = 1 then
                    final <= v;
                end if;
            end if;
        end if;
    end process;

    bcd <= final;
end architecture;
