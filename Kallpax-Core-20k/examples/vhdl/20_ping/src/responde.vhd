-- FPGAeduDesign · Kallpax Core-20k
-- 20 · Decide si la trama es un ARP o un ping para la placa y envía la respuesta
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity responde is
    port (
        clk                : in  std_logic;
        trama              : in  std_logic;            -- pulso: hay una trama correcta
        largo              : in  unsigned(10 downto 0);
        escribe            : in  std_logic;            -- se mira la trama mientras llega
        dir_e              : in  unsigned(10 downto 0);
        byte               : in  std_logic_vector(7 downto 0);
        dir_l              : out unsigned(10 downto 0);
        leido              : in  std_logic_vector(7 downto 0);
        ocupado            : out std_logic;
        hubo_arp, hubo_ping : out std_logic;           -- pulsos
        tx_en              : out std_logic;
        txd                : out std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of responde is
    type cabecera_t is array (0 to 41) of std_logic_vector(7 downto 0);
    signal c : cabecera_t := (others => x"00");        -- los primeros 42 bytes, para decidir

    type estado_t is (LIBRE, DECIDE, PREAMBULO, DATOS, CRC_FINAL, PAUSA);
    signal estado  : estado_t := LIBRE;
    signal es_arp  : std_logic := '0';
    signal n, total : unsigned(10 downto 0) := (others => '0');
    signal fin     : unsigned(10 downto 0) := (others => '0');  -- bytes recibidos sin CRC
    signal parte   : natural range 0 to 3 := 0;
    signal cuenta  : natural range 0 to 63 := 0;
    signal actual, byte_tx : std_logic_vector(7 downto 0) := x"00";
    signal crc     : std_logic_vector(31 downto 0) := (others => '1');
    signal suma    : unsigned(16 downto 0) := (others => '0');
    signal icmp    : unsigned(15 downto 0) := (others => '0');
    signal para_mi, difusion, ip_mia, arp_mio : boolean := false;

    function campo (v : std_logic_vector; i : natural) return std_logic_vector is
    begin                                              -- byte i de una dirección, el primero es el 0
        return v(v'high - 8 * i downto v'high - 8 * i - 7);
    end function;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if escribe = '1' and dir_e < 42 then
                c(to_integer(dir_e)) <= byte;
            end if;
        end if;
    end process;

    ocupado <= '0' when estado = LIBRE else '1';
    dir_l   <= n;

    -- Qué byte toca enviar: el recibido, cambiado donde haga falta
    process (all)
        variable i : natural range 0 to 2047;
    begin
        i := to_integer(n);
        byte_tx <= leido;
        if i < 6 then                                  -- destino: quien preguntó
            byte_tx <= c(6 + i);
        elsif i < 12 then
            byte_tx <= campo(MI_MAC, i - 6);
        elsif es_arp = '1' then
            if i = 21 then byte_tx <= x"02";           -- respuesta
            elsif i >= 22 and i <= 27 then byte_tx <= campo(MI_MAC, i - 22);
            elsif i >= 28 and i <= 31 then byte_tx <= campo(MI_IP, i - 28);
            elsif i >= 32 and i <= 41 then byte_tx <= c(i - 10);  -- MAC e IP de quien preguntó
            end if;
        else
            if i >= 26 and i <= 29 then byte_tx <= campo(MI_IP, i - 26);  -- IP de origen
            elsif i >= 30 and i <= 33 then byte_tx <= c(i - 4);           -- IP de destino
            elsif i = 34 then byte_tx <= x"00";                           -- eco: respuesta
            elsif i = 36 then byte_tx <= std_logic_vector(icmp(15 downto 8));
            elsif i = 37 then byte_tx <= std_logic_vector(icmp(7 downto 0));
            end if;
        end if;
        if n >= fin then                               -- relleno hasta los 60 bytes
            byte_tx <= x"00";
        end if;
    end process;

    process (clk)
        variable d : std_logic_vector(1 downto 0);
        variable v : std_logic_vector(7 downto 0);
    begin
        if rising_edge(clk) then
            hubo_arp  <= '0';
            hubo_ping <= '0';
            para_mi  <= c(0) & c(1) & c(2) & c(3) & c(4) & c(5) = MI_MAC;
            difusion <= c(0) & c(1) & c(2) & c(3) & c(4) & c(5) = x"FFFFFFFFFFFF";
            ip_mia   <= c(30) & c(31) & c(32) & c(33) = MI_IP;
            arp_mio  <= c(38) & c(39) & c(40) & c(41) = MI_IP;
            -- al pasar de pedido (8) a respuesta (0) la suma de comprobación crece en 0x0800
            suma <= ('0' & unsigned(c(36)) & unsigned(c(37))) + x"0800";
            icmp <= suma(15 downto 0) + ("000000000000000" & suma(16));

            case estado is
                when LIBRE =>
                    tx_en <= '0';
                    txd   <= "00";
                    if trama = '1' then
                        estado <= DECIDE;
                        fin    <= largo - 4;
                        cuenta <= 0;
                    end if;
                when DECIDE =>
                    n <= (others => '0');
                    if cuenta /= 3 then
                        cuenta <= cuenta + 1;
                    elsif (difusion or para_mi) and c(12) = x"08" and c(13) = x"06" and c(21) = x"01" and arp_mio then
                        es_arp <= '1'; hubo_arp <= '1'; estado <= PREAMBULO; cuenta <= 0;
                    elsif para_mi and c(12) = x"08" and c(13) = x"00" and c(14) = x"45" and c(23) = x"01"
                          and c(34) = x"08" and ip_mia then
                        es_arp <= '0'; hubo_ping <= '1'; estado <= PREAMBULO; cuenta <= 0;
                    else
                        estado <= LIBRE;
                    end if;
                    if fin < 60 then total <= to_unsigned(60, 11); else total <= fin; end if;
                when PREAMBULO =>                      -- 7 bytes 55 y un D5
                    tx_en <= '1';
                    if cuenta = 31 then
                        txd    <= "11";
                        estado <= DATOS;
                        parte  <= 0;
                        crc    <= (others => '1');
                        actual <= byte_tx;             -- byte 0
                        n      <= n + 1;
                        cuenta <= 0;
                    else
                        txd    <= "01";
                        cuenta <= cuenta + 1;
                    end if;
                when DATOS =>
                    d   := actual(2 * parte + 1 downto 2 * parte);
                    txd <= d;
                    crc <= crc32_2(crc, d);
                    if parte = 3 then
                        parte <= 0;
                        if n = total then
                            estado <= CRC_FINAL;
                            cuenta <= 0;
                        else
                            actual <= byte_tx;
                            n      <= n + 1;
                        end if;
                    else
                        parte <= parte + 1;
                    end if;
                when CRC_FINAL =>                      -- 32 bits, invertidos
                    txd <= not crc(1 downto 0);
                    crc <= "00" & crc(31 downto 2);
                    if cuenta = 15 then
                        estado <= PAUSA;
                        cuenta <= 0;
                    else
                        cuenta <= cuenta + 1;
                    end if;
                when PAUSA =>                          -- silencio entre tramas (96 bits)
                    tx_en <= '0';
                    txd   <= "00";
                    if cuenta = 48 then
                        estado <= LIBRE;
                    else
                        cuenta <= cuenta + 1;
                    end if;
            end case;
        end if;
    end process;
end architecture;
