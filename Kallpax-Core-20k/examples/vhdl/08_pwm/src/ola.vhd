-- FPGAeduDesign · Kallpax Core-20k
-- 08 · Brillo con PWM: una ola de luz recorre los 8 LEDs (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity ola is
    generic (CICLOS_FASE : positive := CLK_HZ / 512);  -- una ola completa por segundo
    port (
        clk : in  std_logic;
        led : out std_logic_vector(7 downto 0)         -- LD1..LD8
    );
end entity;

architecture estructural of ola is
    signal cuenta : unsigned(15 downto 0) := (others => '0');
    signal fase   : unsigned(8 downto 0) := (others => '0');
    signal reloj  : natural range 0 to CICLOS_FASE - 1 := 0;
    type niveles_t is array (0 to 7) of unsigned(7 downto 0);
    signal nivel  : niveles_t := (others => x"00");
begin
    process (clk)
        variable f : unsigned(8 downto 0);
        variable t : unsigned(7 downto 0);
    begin
        if rising_edge(clk) then
            cuenta <= cuenta + 1;
            if reloj = CICLOS_FASE - 1 then
                reloj <= 0;
                fase  <= fase + 1;
            else
                reloj <= reloj + 1;
            end if;
            for i in 0 to 7 loop
                f := fase - to_unsigned(i * 40, 9);    -- cada LED va un poco retrasado
                t := f(7 downto 0);
                if f(8) = '1' then                     -- sube y luego baja
                    t := not t;
                end if;
                -- al cuadrado, porque el ojo no percibe el brillo de forma pareja
                nivel(i) <= resize(shift_right(t * t, 8), 8);
            end loop;
        end if;
    end process;

    canales : for i in 0 to 7 generate
        u_pwm : entity work.pwm port map (cuenta => cuenta(15 downto 8), nivel => nivel(i), salida => led(i));
    end generate;
end architecture;
