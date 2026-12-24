-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 12 · ADS1115: mide el canal A0 y entrega milivoltios
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ads1115 is
    generic (CUARTO : positive; CICLOS_ESPERA : positive);
    port (
        clk   : in    std_logic;
        mv    : out   unsigned(11 downto 0);           -- 0 a 4095 mV
        nuevo : out   std_logic;                       -- pulso: hay una medida nueva
        scl   : inout std_logic;
        sda   : inout std_logic
    );
end entity;

architecture rtl of ads1115 is
    signal paso           : natural range 0 to 15 := 15;
    signal espera         : natural range 0 to CICLOS_ESPERA - 1 := 0;
    signal pedir, listo   : std_logic;
    signal op             : std_logic_vector(1 downto 0);
    signal dato, leido    : std_logic_vector(7 downto 0);
    signal ack            : std_logic;
    signal alto           : std_logic_vector(7 downto 0) := (others => '0');
begin
    -- Guion: configurar (A0, ±4,096 V, continuo), apuntar al resultado y leerlo
    with paso select op <=
        "00" when 0 | 6 | 10,
        "11" when 5 | 9 | 14,
        "10" when 12 | 13,
        "01" when others;

    with paso select dato <=
        x"90" when 1 | 7,                              -- dirección 0x48, escribir
        x"01" when 2,                                  -- registro de configuración
        x"C2" when 3,
        x"83" when 4,
        x"00" when 8,                                  -- registro del resultado
        x"91" when 11,                                 -- dirección 0x48, leer
        x"00" when others;

    ack   <= '1' when paso = 12 else '0';
    pedir <= '1' when paso /= 15 else '0';

    process (clk)
    begin
        if rising_edge(clk) then
            nuevo <= '0';
            if paso = 15 then                          -- pausa entre medidas
                if espera = CICLOS_ESPERA - 1 then
                    espera <= 0;
                    paso   <= 0;
                else
                    espera <= espera + 1;
                end if;
            elsif listo = '1' then                     -- el maestro toma este paso
                if paso = 13 then
                    alto <= leido;                     -- ya llegó el primer byte
                elsif paso = 14 then                   -- y el segundo
                    nuevo <= '1';
                    if alto(7) = '1' then
                        mv <= (others => '0');         -- ruido bajo 0 V
                    else                               -- 1 bit = 0,125 mV: dividir entre 8
                        mv <= unsigned(alto(6 downto 0)) & unsigned(leido(7 downto 3));
                    end if;
                end if;
                paso <= paso + 1;
            end if;
        end if;
    end process;

    u_i2c : entity work.i2c
        generic map (CUARTO => CUARTO)
        port map (clk => clk, pedir => pedir, op => op, dato => dato, ack => ack,
                  listo => listo, leido => leido, scl => scl, sda => sda);
end architecture;
