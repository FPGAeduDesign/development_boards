-- FPGAeduDesign · Kallpax Core-20k
-- 20 · Recibe una trama por RMII: la guarda byte a byte y comprueba su CRC
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity recibe is
    port (
        clk      : in  std_logic;                      -- 50 MHz (REFCLK)
        ocupado  : in  std_logic;                      -- '1': aún se responde la anterior
        crs_dv   : in  std_logic;
        rxd      : in  std_logic_vector(1 downto 0);
        inicio   : out std_logic;                      -- pulso: empieza una trama
        escribe  : out std_logic;
        dir      : out unsigned(10 downto 0);
        byte     : out std_logic_vector(7 downto 0);
        trama    : out std_logic;                      -- pulso: llegó una trama correcta
        largo    : out unsigned(10 downto 0)           -- bytes, con el CRC
    );
end entity;

architecture rtl of recibe is
    type estado_t is (LIBRE, PREAMBULO, DATOS, IGNORAR);
    signal estado : estado_t := LIBRE;
    signal dv     : std_logic := '0';
    signal d      : std_logic_vector(1 downto 0) := "00";
    signal reg    : std_logic_vector(7 downto 0) := x"00";
    signal parte  : natural range 0 to 3 := 0;
    signal n      : unsigned(10 downto 0) := (others => '0');
    signal crc    : std_logic_vector(31 downto 0) := (others => '1');
    signal sin_dv : std_logic := '0';
    signal bueno  : boolean := false;                   -- el CRC cuadra en el último byte entero
begin
    -- El chip cambia sus datos poco después de la subida: se leen en la bajada
    process (clk)
    begin
        if falling_edge(clk) then
            dv <= crs_dv;
            d  <= rxd;
        end if;
    end process;

    process (clk)
        variable siguiente : std_logic_vector(31 downto 0);
    begin
        if rising_edge(clk) then
            inicio  <= '0';
            escribe <= '0';
            trama   <= '0';
            case estado is
                when LIBRE =>
                    if dv = '1' then
                        if ocupado = '1' then estado <= IGNORAR; else estado <= PREAMBULO; end if;
                    end if;
                when PREAMBULO =>                      -- ...01 01 01 11: el 11 marca el inicio
                    if dv = '0' then
                        estado <= LIBRE;
                    elsif d = "11" then
                        estado <= DATOS;
                        inicio <= '1';
                        parte  <= 0;
                        n      <= (others => '0');
                        crc    <= (others => '1');
                        sin_dv <= '0';
                        bueno  <= false;
                    end if;
                when DATOS =>
                    -- Al final CRS_DV alterna antes de caer: dos ciclos seguidos en 0 terminan
                    sin_dv <= not dv;
                    if dv = '0' and sin_dv = '1' then
                        estado <= LIBRE;
                        largo  <= n;
                        if bueno and n >= 64 then
                            trama <= '1';
                        end if;
                    else
                        reg <= d & reg(7 downto 2);
                        siguiente := crc32_2(crc, d);
                        crc       <= siguiente;
                        if parte = 3 then
                            parte   <= 0;
                            bueno   <= siguiente = x"DEBB20E3";
                            escribe <= '1';
                            dir     <= n;
                            byte    <= d & reg(7 downto 2);
                            if n = 2047 then estado <= IGNORAR; else n <= n + 1; end if;
                        else
                            parte <= parte + 1;
                        end if;
                    end if;
                when IGNORAR =>
                    if dv = '0' and d = "00" then
                        estado <= LIBRE;
                    end if;
            end case;
        end if;
    end process;
end architecture;
