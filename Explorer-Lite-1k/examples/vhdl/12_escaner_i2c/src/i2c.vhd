-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 22 · Maestro I2C: una operación a la vez (inicio, escribir, leer, parada)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity i2c is
    generic (
        CUARTO : positive;                            -- ciclos de reloj por cuarto de bit
        FUERTE : boolean := false                     -- '1' forzado en vez de soltar la línea
    );
    port (
        clk    : in    std_logic;
        pedir  : in    std_logic;                     -- '1' con una operación válida
        op     : in    std_logic_vector(1 downto 0);  -- 00 inicio, 01 escribir, 10 leer, 11 parada
        dato   : in    std_logic_vector(7 downto 0);  -- byte a escribir
        ack    : in    std_logic;                     -- al leer: '1' pide otro byte
        listo  : out   std_logic;                     -- '1' cuando acepta la siguiente
        leido  : out   std_logic_vector(7 downto 0);
        nack   : out   std_logic;                     -- tras escribir: '1' si nadie contestó
        scl    : inout std_logic;                     -- drenador abierto: '0' o suelto
        sda    : inout std_logic
    );
end entity;

architecture rtl of i2c is
    signal ocupado        : std_logic := '0';
    signal tipo           : std_logic_vector(1 downto 0) := "00";
    signal cuenta         : natural range 0 to CUARTO - 1 := 0;
    signal fase           : natural range 0 to 3 := 0;
    signal bits           : natural range 0 to 8 := 0;          -- 8 datos + 1 confirmación
    signal trama          : std_logic_vector(8 downto 0) := (others => '1');
    signal entra          : std_logic_vector(8 downto 0) := (others => '1');
    signal scl_o, sda_o   : std_logic := '1';
    signal soltar         : boolean;                  -- le toca hablar al otro por SDA
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if ocupado = '0' then
                if pedir = '1' then
                    ocupado <= '1';
                    tipo    <= op;
                    cuenta  <= 0;
                    fase    <= 0;
                    bits    <= 0;
                    if op = "01" then
                        trama <= dato & '1';                    -- suelta SDA para la confirmación
                    else
                        trama <= x"FF" & not ack;
                    end if;
                end if;
            elsif cuenta /= CUARTO - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                case tipo is
                    when "00" =>                                 -- inicio: SDA baja con SCL alto
                        case fase is
                            when 0 => sda_o <= '1';
                            when 1 => scl_o <= '1';
                            when 2 => sda_o <= '0';
                            when 3 => scl_o <= '0';
                        end case;
                    when "11" =>                                 -- parada: SDA sube con SCL alto
                        case fase is
                            when 0 => sda_o <= '0';
                            when 1 => scl_o <= '1';
                            when 2 => sda_o <= '1';
                            when 3 => null;
                        end case;
                    when others =>                               -- 9 bits
                        case fase is
                            when 0 => sda_o <= trama(8);
                            when 1 => scl_o <= '1';
                            when 2 => entra <= entra(7 downto 0) & to_x01(sda);
                            when 3 => scl_o <= '0';
                        end case;
                end case;
                if fase /= 3 then
                    fase <= fase + 1;
                else
                    fase <= 0;
                    if (tipo = "01" or tipo = "10") and bits /= 8 then
                        bits  <= bits + 1;
                        trama <= trama(7 downto 0) & '1';
                    else
                        ocupado <= '0';
                    end if;
                end if;
            end if;
        end if;
    end process;

    -- Con FUERTE se maneja el '1' (algunas OLED no responden solo con el pull-up)
    soltar <= ocupado = '1' and ((tipo = "01" and bits = 8) or (tipo = "10" and bits /= 8));

    scl   <= '0' when scl_o = '0' else '1' when FUERTE else 'Z';
    sda   <= 'Z' when FUERTE and soltar else '0' when sda_o = '0' else '1' when FUERTE else 'Z';
    listo <= not ocupado;
    leido <= entra(8 downto 1);
    nack  <= entra(0);
end architecture;
