-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 19 · Antirrebote: acepta un cambio del pulsador solo si se mantiene estable
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity antirrebote is
    generic (CICLOS_ESTABLE : positive);
    port (
        clk    : in  std_logic;
        boton  : in  std_logic;
        estado : out std_logic;   -- pulsador ya filtrado
        pulso  : out std_logic    -- '1' un solo ciclo al presionar
    );
end entity;

architecture rtl of antirrebote is
    signal sinc   : std_logic_vector(1 downto 0) := "00";  -- sincroniza con el reloj
    signal firme  : std_logic := '0';
    signal cuenta : natural range 0 to CICLOS_ESTABLE - 1 := 0;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sinc  <= sinc(0) & boton;
            pulso <= '0';
            if sinc(1) = firme then
                cuenta <= 0;
            elsif cuenta /= CICLOS_ESTABLE - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                firme  <= sinc(1);
                pulso  <= sinc(1);
            end if;
        end if;
    end process;

    estado <= firme;
end architecture;
