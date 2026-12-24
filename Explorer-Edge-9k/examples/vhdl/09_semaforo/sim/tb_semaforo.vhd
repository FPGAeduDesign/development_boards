-- 09 · Banco de pruebas: orden y duración de las luces, y botón de peatón

library ieee;
use ieee.std_logic_1164.all;

entity tb_semaforo is
end entity;

architecture sim of tb_semaforo is
    signal clk    : std_logic := '0';
    signal peaton : std_logic := '0';
    signal rgb    : std_logic_vector(2 downto 0);
    signal seg    : std_logic_vector(7 downto 0);
    signal dig    : std_logic_vector(3 downto 0);
    signal fin    : boolean := false;
begin
    uut : entity work.semaforo
        generic map (CICLOS_SEG => 10)   -- un "segundo" de 100 ns, solo para simular
        port map (clk => clk, peaton => peaton, rgb => rgb, seg => seg, dig => dig);

    clk <= not clk after 5 ns when not fin;

    comprobar : process
        variable antes : time;
        procedure esperar (color : std_logic_vector(2 downto 0); dura : time) is
        begin
            antes := now;
            wait on rgb;
            assert now - antes = dura and rgb = color report "Luz o duración incorrecta" severity failure;
        end procedure;
    begin
        wait until rgb = "011";          -- fin del primer verde
        esperar("001", 200 ns);          -- amarillo 2 s, luego rojo
        esperar("010", 500 ns);          -- rojo 5 s, luego verde
        esperar("011", 500 ns);          -- verde 5 s, luego amarillo
        wait until rgb = "010";
        antes := now;
        peaton <= '1';
        wait until rgb = "011";
        assert now - antes <= 200 ns report "El peatón no acorta el verde" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
