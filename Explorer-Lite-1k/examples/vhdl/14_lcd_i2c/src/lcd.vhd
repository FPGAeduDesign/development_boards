-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 14 · LCD HD44780 de 16x2 a través de un expansor PCF8574 (mochila I2C)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lcd is
    generic (
        CUARTO          : positive;                    -- cuarto de bit del I2C
        CICLOS_ARRANQUE : positive;                    -- la pantalla tarda en encender
        CICLOS_ORDEN    : positive;                    -- pausa tras cada orden de preparación
        DIRECCION       : natural
    );
    port (
        clk      : in    std_logic;
        bcd      : in    unsigned(15 downto 0);        -- segundos, cuatro cifras
        scl, sda : inout std_logic
    );
end entity;

architecture rtl of lcd is
    -- Cada paso es un byte para el LCD, enviado en dos mitades de 4 bits
    constant PRIMER_DIBUJO : natural := 8;             -- antes: preparación
    constant ULTIMO        : natural := 41;

    constant LINEA1 : string(1 to 16) := "Explorer Lite-1k";
    constant LINEA2 : string(1 to 16) := "Segundos:   0000";

    type estados is (ARRANQUE, INICIO, ENVIAR, PARADA, PAUSA);
    signal estado       : estados := ARRANQUE;
    signal espera       : natural range 0 to CICLOS_ARRANQUE - 1 := 0;
    signal paso         : natural range 0 to ULTIMO := 0;
    signal n            : natural range 0 to 4 := 0;   -- byte I2C dentro del paso
    signal valor        : std_logic_vector(7 downto 0);
    signal rs           : std_logic;                   -- '0' orden, '1' letra
    signal pedir, listo : std_logic;
    signal op           : std_logic_vector(1 downto 0);
    signal dato         : std_logic_vector(7 downto 0);
    signal ultimo_byte  : boolean;

    function letra (c : character) return std_logic_vector is
    begin
        return std_logic_vector(to_unsigned(character'pos(c), 8));
    end function;
begin
    -- Qué se envía en cada paso
    process (paso, bcd)
        variable columna : natural range 1 to 16;
    begin
        rs    <= '0';
        valor <= x"00";
        case paso is
            when 0 to 2 => valor <= x"30";             -- tres veces: despertar en 8 bits
            when 3      => valor <= x"20";             -- pasar a 4 bits
            when 4      => valor <= x"28";             -- 2 líneas, letra de 5x8
            when 5      => valor <= x"0C";             -- encendida, sin cursor
            when 6      => valor <= x"06";             -- avanzar al escribir
            when 7      => valor <= x"01";             -- borrar
            when 8      => valor <= x"80";             -- ir a la primera línea
            when 9 to 24 =>
                rs    <= '1';
                valor <= letra(LINEA1(paso - 8));
            when 25     => valor <= x"C0";             -- ir a la segunda línea
            when others =>
                columna := paso - 25;
                rs      <= '1';
                case columna is
                    when 13     => valor <= x"3" & std_logic_vector(bcd(15 downto 12));
                    when 14     => valor <= x"3" & std_logic_vector(bcd(11 downto 8));
                    when 15     => valor <= x"3" & std_logic_vector(bcd(7 downto 4));
                    when 16     => valor <= x"3" & std_logic_vector(bcd(3 downto 0));
                    when others => valor <= letra(LINEA2(columna));
                end case;
        end case;
    end process;

    -- PCF8574: D7-D4 datos, D3 luz de fondo, D2 = E, D1 = R/W, D0 = RS.
    -- El LCD toma cada mitad cuando E baja.
    process (n, valor, rs)
    begin
        case n is
            when 0      => dato <= std_logic_vector(to_unsigned(DIRECCION, 7)) & '0';
            when 1      => dato <= valor(7 downto 4) & "110" & rs;
            when 2      => dato <= valor(7 downto 4) & "100" & rs;
            when 3      => dato <= valor(3 downto 0) & "110" & rs;
            when others => dato <= valor(3 downto 0) & "100" & rs;
        end case;
    end process;

    ultimo_byte <= (n = 2 and paso < 4) or n = 4;      -- al inicio se envía solo una mitad
    pedir       <= '1' when estado = INICIO or estado = ENVIAR or estado = PARADA else '0';
    op          <= "00" when estado = INICIO else "11" when estado = PARADA else "01";

    process (clk)
    begin
        if rising_edge(clk) then
            case estado is
                when ARRANQUE =>
                    if espera = CICLOS_ARRANQUE - 1 then
                        espera <= 0;
                        estado <= INICIO;
                    else
                        espera <= espera + 1;
                    end if;
                when INICIO =>
                    if listo = '1' then
                        n      <= 0;
                        estado <= ENVIAR;
                    end if;
                when ENVIAR =>
                    if listo = '1' then
                        if ultimo_byte then
                            estado <= PARADA;
                        else
                            n <= n + 1;
                        end if;
                    end if;
                when PARADA =>
                    if listo = '1' then
                        estado <= PAUSA;
                    end if;
                when PAUSA =>
                    if paso < PRIMER_DIBUJO and espera /= CICLOS_ORDEN - 1 then
                        espera <= espera + 1;
                    else
                        espera <= 0;
                        estado <= INICIO;
                        if paso = ULTIMO then
                            paso <= PRIMER_DIBUJO;
                        else
                            paso <= paso + 1;
                        end if;
                    end if;
            end case;
        end if;
    end process;

    u_i2c : entity work.i2c
        generic map (CUARTO => CUARTO)
        port map (clk => clk, pedir => pedir, op => op, dato => dato, ack => '0',
                  listo => listo, leido => open, scl => scl, sda => sda);
end architecture;
