-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 13 · Lector de Flash: pide el identificador y los 4 primeros bytes (solo lectura)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity lector is
    generic (CICLOS_PAUSA : positive);
    port (
        clk   : in  std_logic;
        id    : out std_logic_vector(23 downto 0);     -- fabricante, tipo, capacidad
        datos : out std_logic_vector(31 downto 0);     -- bytes 0 a 3
        cs_n  : out std_logic;
        sck   : out std_logic;
        mosi  : out std_logic;
        miso  : in  std_logic
    );
end entity;

architecture rtl of lector is
    type estados is (PAUSA, ENVIAR, CERRAR);
    signal estado       : estados := PAUSA;
    signal leer_datos   : std_logic := '0';                  -- '0': identificador
    signal espera       : natural range 0 to CICLOS_PAUSA - 1 := 0;
    signal n            : natural range 0 to 7 := 0;         -- byte de la orden
    signal ultimo       : natural range 3 to 7;
    signal pedir, listo : std_logic;
    signal dato, leido  : std_logic_vector(7 downto 0);
    signal todo         : std_logic_vector(31 downto 0) := (others => '0');
    signal id_r         : std_logic_vector(23 downto 0) := (others => '0');
    signal datos_r      : std_logic_vector(31 downto 0) := (others => '0');
begin
    -- 0x9F: identificador. 0x03 + dirección 000000: leer. Nunca se escribe ni se borra.
    dato <= x"00" when n /= 0 else x"03" when leer_datos = '1' else x"9F";
    ultimo <= 7 when leer_datos = '1' else 3;
    pedir  <= '1' when estado = ENVIAR else '0';
    cs_n   <= '1' when estado = PAUSA else '0';

    process (clk)
    begin
        if rising_edge(clk) then
            case estado is
                when PAUSA =>
                    if espera = CICLOS_PAUSA - 1 then
                        espera <= 0;
                        n      <= 0;
                        estado <= ENVIAR;
                    else
                        espera <= espera + 1;
                    end if;
                when ENVIAR =>
                    if listo = '1' then                      -- el byte anterior ya llegó
                        todo <= todo(23 downto 0) & leido;
                        if n = ultimo then
                            estado <= CERRAR;
                        else
                            n <= n + 1;
                        end if;
                    end if;
                when CERRAR =>
                    if listo = '1' then                      -- último byte recibido
                        if leer_datos = '1' then
                            datos_r <= todo(23 downto 0) & leido;
                        else
                            id_r <= todo(15 downto 0) & leido;
                        end if;
                        leer_datos <= not leer_datos;
                        estado     <= PAUSA;
                    end if;
            end case;
        end if;
    end process;

    id    <= id_r;
    datos <= datos_r;

    u_spi : entity work.spi
        port map (clk => clk, pedir => pedir, dato => dato, listo => listo, leido => leido,
                  sck => sck, mosi => mosi, miso => miso);
end architecture;
