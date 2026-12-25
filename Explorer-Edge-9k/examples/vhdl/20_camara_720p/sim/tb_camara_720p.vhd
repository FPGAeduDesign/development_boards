-- 20 · Banco de pruebas: la ampliación x3 entrega la posición correcta en un cuadro de 1280x720

library ieee;
use ieee.std_logic_1164.all;

entity tb_camara_720p is
end entity;

architecture sim of tb_camara_720p is
    signal clk    : std_logic := '0';
    signal x      : natural range 0 to 1665 := 0;
    signal y      : natural range 0 to 755 := 0;
    signal xv     : natural range 0 to 799;
    signal yv     : natural range 0 to 524;
    signal dentro : std_logic;
    signal fin    : boolean := false;
begin
    uut : entity work.escala
        port map (clk => clk, x => x, y => y, xv => xv, yv => yv, dentro => dentro);

    clk <= not clk after 1 ns when not fin;

    barrido : process (clk)
    begin
        if rising_edge(clk) then
            if x = 1665 then
                x <= 0;
                if y = 755 then y <= 0; else y <= y + 1; end if;
            else
                x <= x + 1;
            end if;
        end if;
    end process;

    comprobar : process (clk)
        variable xa, ya, cuadros, pedidos : natural := 0;
    begin
        if rising_edge(clk) then
            if cuadros >= 1 then                              -- la salida corresponde a xa, ya
                if xa >= 160 and xa < 1120 and ya < 720 then
                    assert dentro = '1' and xv = 2 * ((xa - 160) / 3) + 1
                        report "Columna incorrecta" severity failure;
                    assert yv / 2 = ya / 3 and ((yv mod 2 = 0) = (ya mod 3 = 0))
                        report "Fila incorrecta" severity failure;
                else
                    assert dentro = '0' report "No debe haber imagen aquí" severity failure;
                end if;
                if xv = 0 and yv < 480 and yv mod 2 = 0 then pedidos := pedidos + 1; end if;
            end if;
            if xa = 1665 and ya = 755 then
                if cuadros = 1 then
                    assert pedidos = 240 report "Debe pedir 240 líneas por cuadro" severity failure;
                    report "Prueba terminada";
                    fin <= true;
                end if;
                cuadros := cuadros + 1;
            end if;
            xa := x;  ya := y;
        end if;
    end process;
end architecture;
