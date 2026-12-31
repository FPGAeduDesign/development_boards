-- FPGAeduDesign · Kallpax Core-20k
-- 18 · microSD en modo SPI: inicializa la tarjeta y lee el sector 0 (solo lectura)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity sd is
    generic (
        MEDIO    : positive;                           -- SCLK = reloj / (2 x MEDIO)
        ARRANQUE : positive                            -- espera tras encender, en ciclos
    );
    port (
        clk, reinicia        : in  std_logic;
        cs_n                 : out std_logic;
        sclk, mosi           : out std_logic;
        miso                 : in  std_logic;
        datos                : out sector_t;           -- lo que interesa del sector 0
        estado               : out natural range 0 to 7 -- 0 leyendo, 1 lista; 2 a 6 errores
    );
end entity;

architecture rtl of sd is
    type paso_t is (ESPERA, PULSOS, CMD0, CMD8, CMD55, ACMD41, CMD58, CMD17, FIN);
    type fase_t is (ENVIAR, RESPUESTA, EXTRA, FICHA, BLOQUE, SOLTAR);
    signal paso     : paso_t := ESPERA;
    signal fase     : fase_t := ENVIAR;
    signal cuenta   : natural range 0 to ARRANQUE - 1 := 0;
    signal n        : natural range 0 to 65535 := 0;   -- byte dentro de la fase
    signal intentos : natural range 0 to 4095 := 0;
    signal empezar, listo, ocupado : std_logic := '0';
    signal envia, recibe, r1 : std_logic_vector(7 downto 0) := x"FF";
    signal comando  : std_logic_vector(47 downto 0);
    signal leido    : sector_t := SECTOR_VACIO;
    signal codigo   : natural range 0 to 7 := 0;
    signal cs       : std_logic := '1';
begin
    u_spi : entity work.spi
        generic map (MEDIO => MEDIO)
        port map (clk => clk, empezar => empezar, envia => envia, recibe => recibe, listo => listo,
                  sclk => sclk, mosi => mosi, miso => miso);

    with paso select comando <=                        -- número, argumento y CRC
        x"400000000095" when CMD0,
        x"48000001AA87" when CMD8,
        x"770000000065" when CMD55,
        x"694000000077" when ACMD41,
        x"7A00000000FD" when CMD58,
        x"5100000000FF" when others;                   -- CMD17: leer el sector 0

    envia <= comando(47 - 8 * n downto 40 - 8 * n) when fase = ENVIAR and n < 6 and paso /= PULSOS else x"FF";
    cs_n  <= cs;
    datos <= leido;
    estado <= codigo;

    process (clk)
        procedure error (e : natural) is
        begin
            codigo <= e;
            paso   <= FIN;
            cs     <= '1';
        end procedure;
    begin
        if rising_edge(clk) then
            empezar <= '0';
            if reinicia = '1' then
                paso <= ESPERA; fase <= ENVIAR; cuenta <= 0; n <= 0; intentos <= 0;
                codigo <= 0; cs <= '1'; ocupado <= '0'; leido <= SECTOR_VACIO;
            elsif paso = ESPERA then
                if cuenta = ARRANQUE - 1 then
                    paso <= PULSOS;
                else
                    cuenta <= cuenta + 1;
                end if;
            elsif paso = FIN then
                null;
            elsif ocupado = '0' then
                empezar <= '1';                        -- siempre hay un byte en marcha
                ocupado <= '1';
            elsif listo = '1' then
                ocupado <= '0';
                if paso = PULSOS then                  -- 80 pulsos con CS en alto
                    if n = 9 then
                        paso <= CMD0; n <= 0; cs <= '0';
                    else
                        n <= n + 1;
                    end if;
                else
                    case fase is
                        when ENVIAR =>
                            cs <= '0';
                            if n = 5 then
                                fase <= RESPUESTA; n <= 0;
                            else
                                n <= n + 1;
                            end if;
                        when RESPUESTA =>
                            if recibe(7) = '0' then
                                r1 <= recibe; n <= 0;
                                if (paso = CMD8 and recibe = x"01") or (paso = CMD58) then
                                    fase <= EXTRA;
                                elsif paso = CMD17 then
                                    if recibe = x"00" then fase <= FICHA; else error(5); end if;
                                else
                                    fase <= SOLTAR;
                                end if;
                            elsif n = 15 then          -- nadie contesta
                                if paso = CMD0 and intentos < 20 then
                                    intentos <= intentos + 1; fase <= SOLTAR; r1 <= x"FF";
                                else
                                    error(2);
                                end if;
                            else
                                n <= n + 1;
                            end if;
                        when EXTRA =>                  -- 4 bytes más (R7 y OCR)
                            if paso = CMD58 and n = 0 then
                                leido.alta <= recibe(6);
                            end if;
                            if n = 3 then
                                fase <= SOLTAR;
                            else
                                n <= n + 1;
                            end if;
                        when FICHA =>                  -- el bloque empieza con FE
                            if recibe = x"FE" then
                                fase <= BLOQUE; n <= 0;
                            elsif n = 65535 then
                                error(6);
                            else
                                n <= n + 1;
                            end if;
                        when BLOQUE =>                 -- 512 bytes y 2 de CRC
                            case n is
                                when 450 => leido.tipo <= recibe;
                                when 454 => leido.inicio(7 downto 0) <= recibe;
                                when 455 => leido.inicio(15 downto 8) <= recibe;
                                when 456 => leido.inicio(23 downto 16) <= recibe;
                                when 457 => leido.inicio(31 downto 24) <= recibe;
                                when 510 => leido.firma(15 downto 8) <= recibe;
                                when 511 => leido.firma(7 downto 0) <= recibe;
                                when others => null;
                            end case;
                            if n = 513 then
                                codigo <= 1; paso <= FIN; cs <= '1';
                            else
                                n <= n + 1;
                            end if;
                        when SOLTAR =>                 -- un byte de margen y siguiente comando
                            fase <= ENVIAR; n <= 0;
                            case paso is
                                when CMD0 =>
                                    if r1 = x"01" then
                                        paso <= CMD8;
                                    elsif intentos < 20 then
                                        intentos <= intentos + 1;
                                    else
                                        error(2);
                                    end if;
                                when CMD8 => paso <= CMD55; intentos <= 0;
                                when CMD55 => paso <= ACMD41;
                                when ACMD41 =>
                                    if r1 = x"00" then
                                        paso <= CMD58;
                                    elsif intentos = 4095 then
                                        error(3);
                                    else
                                        intentos <= intentos + 1; paso <= CMD55;
                                    end if;
                                when CMD58 => paso <= CMD17;
                                when others => error(4);
                            end case;
                    end case;
                end if;
            end if;
        end if;
    end process;
end architecture;
