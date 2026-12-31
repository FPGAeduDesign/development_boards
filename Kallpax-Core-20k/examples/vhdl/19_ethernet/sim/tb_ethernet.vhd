-- 19 · Banco de pruebas: un chip de red simulado en la dirección 1, con enlace a 100 Mb

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity tb_ethernet is
end entity;

architecture sim of tb_ethernet is
    signal clk       : std_logic := '0';
    signal mdc, mdio : std_logic;
    signal scl, sda  : std_logic;
    signal led       : std_logic_vector(7 downto 0);
    signal fin       : boolean := false;
begin
    scl <= 'H'; sda <= 'H'; mdio <= 'H';

    uut : entity work.ethernet
        generic map (CUARTO => 2, MEDIO => 4, ARRANQUE => 10, CICLOS_ARRANQUE => 10)
        port map (clk => clk, rmii_mdc => mdc, rmii_mdio => mdio, rmii_tx_en => open, rmii_txd => open, oled_scl => scl, oled_sda => sda, led => led);

    pantalla : entity work.esclavo_i2c
        port map (scl => scl, sda => sda, byte => open, recibidos => open);

    clk <= not clk after 5 ns when not fin;

    chip : process
        variable orden : std_logic_vector(13 downto 0);
        variable unos  : natural := 0;
        variable valor : std_logic_vector(15 downto 0);
    begin
        mdio <= 'Z';
        loop                                           -- preámbulo de unos y el primer cero
            wait until rising_edge(mdc);
            exit when to_x01(mdio) = '0' and unos >= 31;
            if to_x01(mdio) = '1' then unos := unos + 1; else unos := 0; end if;
        end loop;
        unos := 0;
        for i in 12 downto 0 loop
            wait until rising_edge(mdc);
            orden(i) := to_x01(mdio);
        end loop;
        assert orden(12 downto 10) = "110" report "No es una lectura" severity failure;
        wait until rising_edge(mdc);                   -- cambio de sentido
        if orden(9 downto 5) = "00001" then
            case orden(4 downto 0) is
                when "00010" => valor := x"0007";
                when "00011" => valor := x"C131";
                when "00001" => valor := x"782D";
                when "11111" => valor := x"0058";
                when others  => valor := x"0000";
            end case;
            wait for 20 ns;                        -- el chip cambia el dato tras la subida
            mdio <= '0';
            for i in 15 downto 0 loop
                wait until rising_edge(mdc);
                wait for 20 ns;                        -- el chip cambia el dato tras la subida
                mdio <= valor(i);
            end loop;
            wait until rising_edge(mdc);
            wait for 20 ns;
            mdio <= 'Z';
        else
            for i in 0 to 16 loop
                wait until rising_edge(mdc);
            end loop;
        end if;
    end process;

    comprobar : process
    begin
        wait until led = x"03" for 3 ms;
        assert led = x"03" report "No se detecta el chip o el enlace" severity failure;
        wait for 100 us;
        assert << signal uut.datos : red_t >>.dir = x"01" report "Dirección" severity failure;
        assert << signal uut.datos : red_t >>.id1 = x"0007" report "ID1" severity failure;
        assert << signal uut.datos : red_t >>.id2 = x"C131" report "ID2" severity failure;
        assert << signal uut.datos : red_t >>.especial = x"0058" report "Velocidad" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
