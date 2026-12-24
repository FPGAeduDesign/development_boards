-- 03 · Banco de pruebas: recorre los 16 números

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_binario_display is
end entity;

architecture sim of tb_binario_display is
    signal sw, dig : std_logic_vector(3 downto 0);
    signal seg     : std_logic_vector(7 downto 0);
begin
    uut : entity work.binario_display port map (sw => sw, seg => seg, dig => dig);

    comprobar : process
        type tabla is array (0 to 15) of std_logic_vector(7 downto 0);
        constant esperado : tabla := (x"3F", x"06", x"5B", x"4F", x"66", x"6D", x"7D", x"07",
                                      x"7F", x"6F", x"77", x"7C", x"39", x"5E", x"79", x"71");
        variable n : std_logic_vector(3 downto 0);
    begin
        for i in 0 to 15 loop
            n := std_logic_vector(to_unsigned(i, 4));
            sw <= n(0) & n(1) & n(2) & n(3);       -- DIP 1 es el de más peso
            wait for 10 ns;
            assert seg = esperado(i) and dig = "1000" report "Falla el número " & integer'image(i) severity failure;
        end loop;
        report "Prueba terminada";
        wait;
    end process;
end architecture;
