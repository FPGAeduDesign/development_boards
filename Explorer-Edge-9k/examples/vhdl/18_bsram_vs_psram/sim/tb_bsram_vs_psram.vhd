-- 18 · Banco de pruebas: qué memoria se ve en cada lado, la línea y los rótulos

library ieee;
use ieee.std_logic_1164.all;

entity tb_bsram_vs_psram is
end entity;

architecture sim of tb_bsram_vs_psram is
    signal x                : natural range 0 to 799 := 0;
    signal y                : natural range 0 to 524 := 0;
    signal solo_b, solo_p   : std_logic := '0';
    signal color            : std_logic_vector(15 downto 0);
begin
    uut : entity work.comparador
        port map (x => x, y => y, solo_bsram => solo_b, solo_psram => solo_p,
                  bsram => x"1111", psram => x"2222", color => color);

    comprobar : process
        procedure mira (px, py : natural; esperado : std_logic_vector(15 downto 0); que : string) is
        begin
            x <= px; y <= py; wait for 1 ns;
            assert color = esperado report que severity failure;
        end procedure;
    begin
        mira(10, 200, x"1111", "Izquierda debe ser BSRAM");
        mira(600, 200, x"2222", "Derecha debe ser PSRAM");
        mira(319, 200, x"FFFF", "Falta la línea divisoria");
        mira(100, 16, x"FFFF", "Falta la B de BSRAM");
        mira(420, 16, x"FFFF", "Falta la P de PSRAM");
        mira(120, 16, x"0000", "El rótulo necesita fondo negro");
        solo_b <= '1';
        mira(600, 200, x"1111", "Solo BSRAM");
        mira(319, 200, x"1111", "Sin línea en pantalla completa");
        mira(420, 16, x"1111", "No debe verse el rótulo PSRAM");
        solo_b <= '0'; solo_p <= '1';
        mira(10, 200, x"2222", "Solo PSRAM");
        report "Prueba terminada";
        wait;
    end process;
end architecture;
