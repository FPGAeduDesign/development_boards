-- 18 · Banco de pruebas: una tarjeta SDHC simulada responde a la inicialización y a la lectura

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity tb_microsd is
end entity;

architecture sim of tb_microsd is
    signal clk                    : std_logic := '0';
    signal cs, sclk, mosi         : std_logic;
    signal miso                   : std_logic := '1';
    signal scl, sda               : std_logic;
    signal led                    : std_logic_vector(7 downto 0);
    signal fin                    : boolean := false;
begin
    scl <= 'H'; sda <= 'H';

    uut : entity work.microsd
        generic map (CUARTO => 2, MEDIO => 4, ARRANQUE => 10, CICLOS_ARRANQUE => 10)
        port map (clk => clk, s1 => '0', sd_cs => cs, sd_clk => sclk, sd_mosi => mosi, sd_miso => miso,
                  oled_scl => scl, oled_sda => sda, led => led);

    pantalla : entity work.esclavo_i2c
        port map (scl => scl, sda => sda, byte => open, recibidos => open);

    clk <= not clk after 5 ns when not fin;

    tarjeta : process
        variable orden : std_logic_vector(47 downto 0);
        variable acmd  : natural := 0;

        procedure responde (b : std_logic_vector(7 downto 0)) is
        begin
            for i in 7 downto 0 loop
                miso <= b(i);                          -- cambia tras la bajada de SCLK
                wait until falling_edge(sclk);
            end loop;
            miso <= '1';
        end procedure;

        function dato (i : natural) return std_logic_vector is
        begin
            case i is
                when 450 => return x"0C";
                when 454 => return x"00";
                when 455 => return x"20";
                when 510 => return x"55";
                when 511 => return x"AA";
                when others => return x"00";
            end case;
        end function;
    begin
        wait until rising_edge(sclk) and cs = '0' and mosi = '0';   -- bit de inicio del comando
        orden := (others => '0');
        for i in 46 downto 0 loop
            wait until rising_edge(sclk);
            orden(i) := mosi;
        end loop;
        wait until falling_edge(sclk);
        responde(x"FF");                               -- un byte de espera
        case to_integer(unsigned(orden(45 downto 40))) is
            when 0  => responde(x"01");
            when 8  => responde(x"01"); responde(x"00"); responde(x"00"); responde(x"01"); responde(x"AA");
            when 55 => responde(x"01");
            when 41 =>
                acmd := acmd + 1;
                if acmd < 3 then responde(x"01"); else responde(x"00"); end if;
            when 58 => responde(x"00"); responde(x"C0"); responde(x"FF"); responde(x"80"); responde(x"00");
            when 17 =>
                responde(x"00"); responde(x"FF"); responde(x"FE");
                for i in 0 to 511 loop
                    responde(dato(i));
                end loop;
            when others => responde(x"05");
        end case;
    end process;

    comprobar : process
    begin
        wait until led /= x"00" for 3 ms;
        assert led = x"01" report "La tarjeta no se leyó" severity failure;
        assert << signal uut.datos : sector_t >>.tipo = x"0C" report "Tipo de partición" severity failure;
        assert << signal uut.datos : sector_t >>.inicio = x"00002000" report "Inicio" severity failure;
        assert << signal uut.datos : sector_t >>.firma = x"55AA" report "Firma" severity failure;
        assert << signal uut.datos : sector_t >>.alta = '1' report "Debe ser SDHC" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
