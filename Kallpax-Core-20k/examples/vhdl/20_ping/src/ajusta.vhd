-- FPGAeduDesign · Kallpax Core-20k
-- 20 · Al arrancar pide al chip de red que negocie solo 100 Mb (este diseño no entiende 10 Mb)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity ajusta is
    generic (ESPERA : positive := CLK_HZ / 10);        -- tiempo antes de cada escritura
    port (
        clk  : in    std_logic;
        mdc  : out   std_logic;
        mdio : inout std_logic
    );
end entity;

architecture rtl of ajusta is
    signal paso    : natural range 0 to 2 := 0;
    signal cuenta  : natural range 0 to ESPERA - 1 := 0;
    signal empezar : std_logic := '0';
    signal reg     : unsigned(4 downto 0) := (others => '0');
    signal valor   : std_logic_vector(15 downto 0) := x"0000";
begin
    u_mdio : entity work.mdio
        generic map (MEDIO => CLK_HZ / 2_000_000)      -- MDC a 1 MHz
        port map (clk => clk, empezar => empezar, escribir => '1', valor => valor,
                  dir => "00000", reg => reg, dato => open, listo => open, mdc => mdc, mdio => mdio);

    process (clk)
    begin
        if rising_edge(clk) then
            empezar <= '0';
            if paso /= 2 then
                if cuenta /= ESPERA - 1 then
                    cuenta <= cuenta + 1;
                else
                    cuenta  <= 0;
                    empezar <= '1';
                    paso    <= paso + 1;
                    if paso = 0 then
                        reg <= "00100"; valor <= x"0181";  -- registro 4: ofrecer solo 100 Mb
                    else
                        reg <= "00000"; valor <= x"3300";  -- registro 0: negociar de nuevo
                    end if;
                end if;
            end if;
        end if;
    end process;
end architecture;
