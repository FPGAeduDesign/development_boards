-- FPGAeduDesign · Kallpax Core-20k
-- 09 · Control del semáforo: máquina de estados con cuenta regresiva
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity control is
    generic (
        T_VERDE    : positive := 5;                    -- segundos, de 1 a 9
        T_AMARILLO : positive := 2;
        T_ROJO     : positive := 5
    );
    port (
        clk    : in  std_logic;
        seg1   : in  std_logic;                        -- un pulso por segundo
        peaton : in  std_logic;                        -- acorta el verde
        luces  : out std_logic_vector(2 downto 0);     -- (0) rojo, (1) amarillo, (2) verde
        quedan : out natural range 0 to 9
    );
end entity;

architecture fsm of control is
    type estados is (VERDE, AMARILLO, ROJO);
    signal estado : estados := VERDE;
    signal resto  : natural range 0 to 9 := T_VERDE;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if peaton = '1' and estado = VERDE and resto > 2 then
                resto <= 2;
            elsif seg1 = '1' then
                if resto > 1 then
                    resto <= resto - 1;
                else
                    case estado is
                        when VERDE    => estado <= AMARILLO; resto <= T_AMARILLO;
                        when AMARILLO => estado <= ROJO;     resto <= T_ROJO;
                        when ROJO     => estado <= VERDE;    resto <= T_VERDE;
                    end case;
                end if;
            end if;
        end if;
    end process;

    with estado select luces <=
        "100" when VERDE,
        "010" when AMARILLO,
        "001" when ROJO;

    quedan <= resto;
end architecture;
