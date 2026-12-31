-- FPGAeduDesign · Kallpax Core-20k
-- 07 · Contador binario manual con dos pulsadores y reset (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity pulsadores is
    generic (
        CICLOS_ESTABLE : positive := CLK_HZ / 100   -- 10 ms de antirrebote
    );
    port (
        clk : in  std_logic;
        inc : in  std_logic;                        -- S1: suma 1
        dec : in  std_logic;                        -- S2: resta 1
        rst : in  std_logic;                        -- S3: pone la cuenta en cero
        led : out std_logic_vector(7 downto 0)      -- LD1..LD8: la cuenta en binario
    );
end entity;

architecture estructural of pulsadores is
    signal cuenta         : unsigned(7 downto 0) := (others => '0');
    signal inc_on, dec_on : std_logic;
    signal inc_p, dec_p   : std_logic;
    signal rst_s          : std_logic_vector(1 downto 0) := "00";  -- sincroniza el reset
begin
    u_inc : entity work.antirrebote
        generic map (CICLOS_ESTABLE => CICLOS_ESTABLE)
        port map (clk => clk, boton => inc, estado => inc_on, pulso => inc_p);

    u_dec : entity work.antirrebote
        generic map (CICLOS_ESTABLE => CICLOS_ESTABLE)
        port map (clk => clk, boton => dec, estado => dec_on, pulso => dec_p);

    process (clk)
    begin
        if rising_edge(clk) then
            rst_s <= rst_s(0) & rst;
            if rst_s(1) = '1' then
                cuenta <= (others => '0');
            elsif inc_p = '1' then
                cuenta <= cuenta + 1;
            elsif dec_p = '1' then
                cuenta <= cuenta - 1;
            end if;
        end if;
    end process;

    led <= std_logic_vector(cuenta);
end architecture;
