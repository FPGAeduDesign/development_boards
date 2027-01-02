-- FPGAeduDesign · Kallpax Core-20k
-- 02 · Banco de pruebas: las cuatro combinaciones de entrada
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity tb_compuertas is
end entity;

architecture sim of tb_compuertas is
    signal sw  : std_logic_vector(1 downto 0);
    signal led : std_logic_vector(7 downto 0);
begin
    uut : entity work.compuertas port map (sw => sw, led => led);
    process
        type tabla_t is array (0 to 3) of std_logic_vector(7 downto 0);
        -- LD8 ... LD1 para (SW2, SW1) = 00, 01, 10, 11
        constant ESPERADO : tabla_t := ("11111000", "10001110", "01001110", "00100011");
        type entradas_t is array (0 to 3) of std_logic_vector(1 downto 0);
        constant ENTRADAS : entradas_t := ("00", "01", "10", "11");
    begin
        for i in 0 to 3 loop
            sw <= ENTRADAS(i);
            wait for 10 ns;
            assert led = ESPERADO(i) report "falla con SW = " & to_string(ENTRADAS(i)) & ": " & to_string(led) severity failure;
        end loop;
        sw <= "00";  -- vuelve a la primera fila: así la última también se ve en las ondas
        wait for 10 ns;
        report "Prueba terminada";
        wait;
    end process;
end architecture;
