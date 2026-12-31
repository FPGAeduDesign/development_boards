-- 20 · Banco de pruebas: una "PC" pregunta por ARP y envía un ping; se revisan las dos respuestas

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity tb_ping is
end entity;

architecture sim of tb_ping is
    type bytes_t is array (natural range <>) of natural range 0 to 255;
    signal clk       : std_logic := '0';
    signal crs_dv    : std_logic := '0';
    signal rxd, txd  : std_logic_vector(1 downto 0) := "00";
    signal tx_en, tx : std_logic;
    signal scl, sda  : std_logic;
    signal led       : std_logic_vector(7 downto 0);
    signal fin       : boolean := false;

    signal dato_rx   : bytes_t(0 to 127);              -- última respuesta capturada
    signal largo_rx  : natural := 0;
    signal respuestas : natural := 0;

    constant PC_MAC : bytes_t(0 to 5) := (16#0A#, 16#1B#, 16#2C#, 16#3D#, 16#4E#, 16#5F#);
    constant FP_MAC : bytes_t(0 to 5) := (16#02#, 16#46#, 16#50#, 16#47#, 16#41#, 16#01#);
    constant PC_IP  : bytes_t(0 to 3) := (192, 168, 100, 1);
    constant FP_IP  : bytes_t(0 to 3) := (192, 168, 100, 50);
    constant TODOS  : bytes_t(0 to 5) := (others => 255);
    constant CEROS  : bytes_t(0 to 17) := (others => 0);
begin
    scl <= 'H'; sda <= 'H';
    clk <= not clk after 10 ns when not fin;

    uut : entity work.ping
        generic map (CUARTO => 2, CICLOS_ARRANQUE => 10, ESPERA_AJUSTE => 10)
        port map (rmii_refclk => clk, rmii_crs_dv => crs_dv, rmii_rxd => rxd, rmii_tx_en => tx_en, rmii_txd => txd, rmii_mdc => open, rmii_mdio => open,
                  rx => '1', tx => tx, oled_scl => scl, oled_sda => sda, led => led);

    captura : process
        variable b     : std_logic_vector(7 downto 0);
        variable buf   : bytes_t(0 to 127);
        variable n, k  : natural;
        variable crc   : std_logic_vector(31 downto 0);
    begin
        wait until rising_edge(tx_en);
        loop                                           -- preámbulo, hasta el "11"
            wait until falling_edge(clk);
            exit when txd = "11";
        end loop;
        n := 0; k := 0; crc := (others => '1');
        loop
            wait until falling_edge(clk);
            exit when tx_en = '0';
            b := txd & b(7 downto 2);
            crc := crc32_2(crc, txd);
            k := k + 1;
            if k = 4 then k := 0; buf(n) := to_integer(unsigned(b)); n := n + 1; end if;
        end loop;
        assert crc = x"DEBB20E3" report "La respuesta tiene mal el CRC" severity failure;
        dato_rx <= buf; largo_rx <= n;
        respuestas <= respuestas + 1;
    end process;

    pc : process
        procedure envia (t : bytes_t) is
            variable crc : std_logic_vector(31 downto 0) := (others => '1');
            procedure par (d : std_logic_vector(1 downto 0)) is
            begin
                wait until rising_edge(clk);
                wait for 3 ns;                         -- como el chip: cambia tras la subida
                crs_dv <= '1'; rxd <= d;
            end procedure;
            procedure byte (v : natural; suma : boolean) is
                variable b : std_logic_vector(7 downto 0) := std_logic_vector(to_unsigned(v, 8));
            begin
                for i in 0 to 3 loop
                    par(b(2 * i + 1 downto 2 * i));
                    if suma then crc := crc32_2(crc, b(2 * i + 1 downto 2 * i)); end if;
                end loop;
            end procedure;
            variable f : std_logic_vector(31 downto 0);
        begin
            for i in 1 to 7 loop byte(16#55#, false); end loop;
            byte(16#D5#, false);
            for i in t'range loop byte(t(i), true); end loop;
            f := not crc;
            for i in 0 to 3 loop byte(to_integer(unsigned(f(8 * i + 7 downto 8 * i))), false); end loop;
            wait until rising_edge(clk);
            wait for 3 ns;
            crs_dv <= '0'; rxd <= "00";
        end procedure;

        -- ARP: "¿quién tiene 192.168.100.50?"
        constant ARP : bytes_t(0 to 59) := TODOS & PC_MAC & (8, 6, 0, 1, 8, 0, 6, 4, 0, 1) & PC_MAC & PC_IP
                                           & (0, 0, 0, 0, 0, 0) & FP_IP & CEROS;
        -- ping: cabecera IP (20), ICMP eco (8) y 32 bytes de datos; suma ICMP de ejemplo 4D5A
        constant DATOS : bytes_t(0 to 31) := (97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112,
                                              113, 114, 115, 116, 117, 118, 119, 97, 98, 99, 100, 101, 102, 103, 104, 105);
        constant ECO : bytes_t(0 to 73) := FP_MAC & PC_MAC & (8, 0, 16#45#, 0, 0, 60, 16#12#, 16#34#, 0, 0, 128, 1, 16#AA#, 16#BB#)
                                           & PC_IP & FP_IP & (8, 0, 16#4D#, 16#5A#, 0, 1, 0, 7) & DATOS;
    begin
        wait for 1 us;
        envia(ARP);
        wait until respuestas = 1 for 100 us;
        assert respuestas = 1 report "No responde el ARP" severity failure;
        assert largo_rx = 64 report "Largo del ARP" severity failure;
        assert dato_rx(0 to 5) = PC_MAC and dato_rx(6 to 11) = FP_MAC report "MAC del ARP" severity failure;
        assert dato_rx(21) = 2 and dato_rx(22 to 27) = FP_MAC and dato_rx(28 to 31) = FP_IP
               and dato_rx(32 to 37) = PC_MAC and dato_rx(38 to 41) = PC_IP report "Contenido del ARP" severity failure;
        wait for 2 us;
        envia(ECO);
        wait until respuestas = 2 for 100 us;
        assert respuestas = 2 report "No responde el ping" severity failure;
        assert largo_rx = 78 report "Largo del ping" severity failure;
        assert dato_rx(0 to 5) = PC_MAC and dato_rx(6 to 11) = FP_MAC report "MAC del ping" severity failure;
        assert dato_rx(26 to 29) = FP_IP and dato_rx(30 to 33) = PC_IP report "IP del ping" severity failure;
        assert dato_rx(34) = 0 and dato_rx(36) = 16#55# and dato_rx(37) = 16#5A# report "ICMP" severity failure;
        assert dato_rx(42 to 73) = DATOS report "Los datos no vuelven iguales" severity failure;
        assert led = x"01" report "Contador de pings" severity failure;
        report "Prueba terminada";
        fin <= true;
        wait;
    end process;
end architecture;
