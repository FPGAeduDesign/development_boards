-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 15 · Recorre el teclado 4x4: pone una fila en alto cada vez y mira qué columna sube
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity matriz is
    generic (
        CICLOS_FASE   : positive;                      -- espera en cada fila
        CICLOS_VUELTA : positive;                      -- cada cuánto se revisa el teclado
        VUELTAS       : positive                       -- lecturas iguales para aceptar (antirrebote)
    );
    port (
        clk      : in  std_logic;
        columna  : in  std_logic_vector(3 downto 0);   -- '1' = tecla pulsada en la fila activa
        fila     : out std_logic_vector(3 downto 0);   -- '1' = fila activa (en alto)
        leyendo  : out std_logic;                      -- '1' mientras se revisa el teclado
        nueva    : out std_logic;                      -- pulso: se pulsó una tecla
        tecla    : out natural range 0 to 15           -- fila * 4 + columna
    );
end entity;

architecture rtl of matriz is
    signal t             : natural range 0 to CICLOS_VUELTA - 1 := 0;
    signal cuenta        : natural range 0 to CICLOS_FASE - 1 := 0;
    signal f             : natural range 0 to 4 := 4;            -- 4 = no se está leyendo
    signal c1, c2        : std_logic_vector(3 downto 0) := "0000";
    signal hay           : boolean := false;
    signal vista, previa : natural range 0 to 16 := 16;          -- 16 = ninguna
    signal aceptada      : natural range 0 to 16 := 16;
    signal iguales       : natural range 0 to VUELTAS := 0;
    signal fin           : boolean := false;                     -- vuelta recién terminada
begin
    fila    <= "0001" when f = 0 else "0010" when f = 1 else "0100" when f = 2 else "1000" when f = 3 else "0000";
    leyendo <= '0' when f = 4 else '1';
    tecla   <= aceptada mod 16;

    process (clk)
    begin
        if rising_edge(clk) then
            c1    <= columna;
            c2    <= c1;
            nueva <= '0';
            if t = CICLOS_VUELTA - 1 then t <= 0; else t <= t + 1; end if;

            fin <= false;
            if fin then                                            -- un ciclo después: 'vista' ya es la definitiva
                previa <= vista;
                if vista /= previa then
                    iguales <= 0;
                elsif iguales /= VUELTAS then
                    iguales <= iguales + 1;
                elsif aceptada /= vista then
                    aceptada <= vista;
                    if vista /= 16 then nueva <= '1'; end if;
                end if;
            end if;

            if f = 4 then
                if t = 0 then
                    f <= 0; cuenta <= 0; hay <= false; vista <= 16;
                end if;
            elsif cuenta /= CICLOS_FASE - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if not hay then                                    -- se queda con la primera tecla
                    for k in 0 to 3 loop
                        if c2(k) = '1' then
                            vista <= f * 4 + k; hay <= true; exit;
                        end if;
                    end loop;
                end if;
                f <= f + 1;
                fin <= f = 3;
            end if;
        end if;
    end process;
end architecture;
