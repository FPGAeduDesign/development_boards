-- 16 · Banco de pruebas: dos pasadas sin errores y después errores forzados

library ieee;
use ieee.std_logic_1164.all;

entity tb_prueba_psram is
end entity;

architecture sim of tb_prueba_psram is
    signal clk            : std_logic := '0';
    signal sw             : std_logic := '0';
    signal led            : std_logic_vector(1 downto 0);
    signal ck, ck_n, cs_n : std_logic_vector(1 downto 0);
    signal dq             : std_logic_vector(15 downto 0);
    signal rwds           : std_logic_vector(1 downto 0);
    signal fin            : boolean := false;
begin
    uut : entity work.prueba_psram
        generic map (RELOJ_HZ => 1_000_000, ULTIMA => 48, CICLOS_REFRESCO => 5)
        port map (clk => clk, sw => sw, led => led, seg => open, dig => open,
                  O_psram_ck => ck, O_psram_ck_n => ck_n, O_psram_cs_n => cs_n, O_psram_reset_n => open,
                  IO_psram_dq => dq, IO_psram_rwds => rwds);

    memoria : entity work.modelo_psram
        port map (ck => ck(0), cs_n => cs_n(0), dq => dq);

    clk <= not clk after 500 ns when not fin;

    comprobar : process
    begin
        wait until led(0) = '1' for 3 ms;
        assert led = "01" report "La primera pasada debe salir sin errores" severity failure;
        wait until led(0) = '0' for 3 ms;
        assert led = "00" report "La segunda pasada debe salir sin errores" severity failure;
        sw <= '1';
        wait until led(1) = '1' for 3 ms;
        assert led(1) = '1' report "Los errores forzados no se avisan" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
