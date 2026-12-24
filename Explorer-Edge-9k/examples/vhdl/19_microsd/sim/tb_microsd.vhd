-- 19 · Banco de pruebas: inicia una tarjeta simulada, lee el sector 0 y revisa display y UART

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_microsd is
end entity;

architecture sim of tb_microsd is
    signal clk                 : std_logic := '0';
    signal sw                  : std_logic_vector(1 downto 0) := "00";
    signal cs, sck, mosi, miso : std_logic;
    signal tx                  : std_logic;
    signal seg                 : std_logic_vector(7 downto 0);
    signal dig                 : std_logic_vector(3 downto 0);
    signal fin                 : boolean := false;

    type imagen is array (0 to 3) of std_logic_vector(7 downto 0);
    signal visto : imagen;
begin
    uut : entity work.microsd
        generic map (LENTO => 4, RAPIDO => 2, CICLOS_PAUSA => 20, CICLOS_BIT => 4,
                     CICLOS_REBOTE => 4, CICLOS_REFRESCO => 5)
        port map (clk => clk, sw => sw, btn => '0', sd_cs => cs, sd_clk => sck, sd_mosi => mosi,
                  sd_miso => miso, tx => tx, seg => seg, dig => dig);

    tarjeta : entity work.modelo_sd
        port map (cs_n => cs, sck => sck, mosi => mosi, miso => miso);

    clk <= not clk after 5 ns when not fin;

    mirar : process (clk)
    begin
        if falling_edge(clk) then
            for i in 0 to 3 loop
                if dig(i) = '1' then visto(i) <= seg; end if;
            end loop;
        end if;
    end process;

    comprobar : process
        variable c : std_logic_vector(7 downto 0);
        type texto is array (1 to 6) of natural;
        constant ESPERADO : texto := (69, 66, 32, 69, 67, 32);          -- "EB EC "
    begin
        for k in texto'range loop
            wait until falling_edge(tx);
            wait for 60 ns;                                             -- centro del primer bit
            for i in 0 to 7 loop c(i) := tx; wait for 40 ns; end loop;
            assert to_integer(unsigned(c)) = ESPERADO(k) report "Volcado UART incorrecto" severity failure;
        end loop;
        wait for 1 us;
        assert visto = (x"3F", x"3F", x"3F", x"4F") report "Se esperaba 0003 (SDHC)" severity failure;
        sw <= "01"; wait for 1 us;
        assert visto = (x"6D", x"6D", x"77", x"77") report "Se esperaba la firma 55AA" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
