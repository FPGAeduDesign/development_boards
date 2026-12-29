-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 17 · Mide con el HC-SR04: dispara, cronometra el eco y lo entrega en milímetros (BCD)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity medidor is
    generic (
        CICLOS_DISPARO : positive;                     -- ancho del disparo (10 us)
        CICLOS_PERIODO : positive;                     -- una medida cada tanto (100 ms)
        CICLOS_PASO    : positive                      -- eco por cada unidad que se cuenta (1 mm: 5,8 us)
    );
    port (
        clk            : in  std_logic;
        eco            : in  std_logic;
        disparo        : out std_logic;
        nueva          : out std_logic;                -- pulso: um..un acaban de actualizarse
        um, ce, de, un : out natural range 0 to 9      -- distancia; 0000 = sin respuesta
    );
end entity;

architecture rtl of medidor is
    signal inicio        : std_logic;
    signal pulso         : natural range 0 to CICLOS_DISPARO := 0;
    signal e1, e2, e3    : std_logic := '0';
    signal t             : natural range 0 to CICLOS_PASO - 1 := 0;
    signal m, c, d, u    : natural range 0 to 9 := 0;              -- cuenta del eco en curso
    signal listo         : boolean := false;                       -- ya hubo un eco en este periodo
begin
    u_periodo : entity work.divisor
        generic map (CICLOS => CICLOS_PERIODO)
        port map (clk => clk, pulso => inicio);

    disparo <= '1' when pulso /= 0 else '0';

    process (clk)
    begin
        if rising_edge(clk) then
            e1 <= eco; e2 <= e1; e3 <= e2;
            nueva <= '0';

            if inicio = '1' then
                pulso <= CICLOS_DISPARO;
                if not listo then                         -- el periodo anterior no tuvo eco
                    um <= 0; ce <= 0; de <= 0; un <= 0;
                    nueva <= '1';
                end if;
                listo <= false;
            elsif pulso /= 0 then
                pulso <= pulso - 1;
            end if;

            if e2 = '1' and e3 = '0' then                 -- empieza el eco
                t <= 1; m <= 0; c <= 0; d <= 0; u <= 0;     -- este ciclo ya cuenta
            elsif e2 = '1' then
                if t /= CICLOS_PASO - 1 then
                    t <= t + 1;
                else                                      -- un paso más
                    t <= 0;
                    if u /= 9 then u <= u + 1;
                    else
                        u <= 0;
                        if d /= 9 then d <= d + 1;
                        else
                            d <= 0;
                            if c /= 9 then c <= c + 1;
                            else c <= 0; if m /= 9 then m <= m + 1; end if;
                            end if;
                        end if;
                    end if;
                end if;
            elsif e3 = '1' then                           -- terminó: se muestra
                um <= m; ce <= c; de <= d; un <= u;
                listo <= true;
                nueva <= '1';
            end if;
        end if;
    end process;
end architecture;
