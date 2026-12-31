-- 15 · Banco de pruebas: comprueba las 42 notas de la canción, en orden

library ieee;
use ieee.std_logic_1164.all;

entity tb_estrellita is
end entity;

architecture sim of tb_estrellita is
    signal clk                      : std_logic := '0';
    signal tx, bclk, lrclk, din, sd : std_logic;
    signal led                      : std_logic_vector(7 downto 0);
    signal fin                      : boolean := false;
begin
    uut : entity work.estrellita
        generic map (TIEMPO => 100)                    -- cortísimo, solo para simular
        port map (clk => clk, tx => tx, bclk => bclk, lrclk => lrclk, din => din, sd_mode => sd, led => led);

    clk <= not clk after 5 ns when not fin;

    comprobar : process
        constant ESPERADO : string := "115566544332215544332554433211556654433221";
    begin
        for i in ESPERADO'range loop
            wait until sd = '1';
            wait for 100 ns;
            assert led(character'pos(ESPERADO(i)) - character'pos('1')) = '1'
                report "Nota equivocada: " & integer'image(i) severity failure;
            wait until sd = '0';
        end loop;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
