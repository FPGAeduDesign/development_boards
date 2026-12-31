-- FPGAeduDesign · Kallpax Core-20k
-- 29 · Nivel: sigue el volumen y lo muestra como una barra de 8 LEDs
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity nivel is
    generic (PRIMERO : positive := 7);                 -- el primer LED enciende desde 2^PRIMERO
    port (
        clk     : in  std_logic;
        nueva   : in  std_logic;
        muestra : in  signed(15 downto 0);
        led     : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of nivel is
    signal tamano : unsigned(15 downto 0) := (others => '0');  -- la muestra sin signo
    signal pico   : unsigned(23 downto 0) := (others => '0');  -- 16 bits y 8 decimales
    signal medir  : std_logic := '0';
begin
    process (clk)
    begin
        if rising_edge(clk) then
            medir <= nueva;
            if nueva = '1' then
                tamano <= unsigned(abs(muestra));
            end if;
            if medir = '1' then
                if tamano > pico(23 downto 8) then
                    pico <= tamano & x"00";            -- sube de golpe
                else
                    pico <= pico - pico(23 downto 12); -- y baja poco a poco
                end if;
            end if;
            for i in led'range loop                    -- cada LED pide el doble que el anterior
                led(i) <= '0';
                if pico(23 downto 8) >= 2 ** (PRIMERO + i) then
                    led(i) <= '1';
                end if;
            end loop;
        end if;
    end process;
end architecture;
