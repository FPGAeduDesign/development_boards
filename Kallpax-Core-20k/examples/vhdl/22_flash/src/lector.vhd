-- FPGAeduDesign · Kallpax Core-20k
-- 22 · Lee de la Flash su identificación, su número único y sus primeros bytes (nunca escribe)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity lector is
    generic (MEDIO : positive; ESPERA : positive);
    port (
        clk, repetir : in  std_logic;
        datos        : out datos_t;
        direccion    : out unsigned(15 downto 0);      -- dónde empiezan los 8 bytes de datos
        listo        : out std_logic;                  -- '1' cuando 'datos' está completo
        cs_n, sclk, mosi : out std_logic;
        miso         : in  std_logic
    );
end entity;

architecture rtl of lector is
    -- Cada orden: cuántos bytes se envían (y cuáles) y cuántos se guardan
    type orden_t is record
        envia  : std_logic_vector(39 downto 0);
        cuantos, guarda : natural range 0 to 8;
    end record;
    type ordenes_t is array (0 to 3) of orden_t;
    constant ORDENES : ordenes_t := (
        (x"AB00000000", 1, 0),                         -- despertar, por si estuviera en reposo
        (x"9F00000000", 1, 3),                         -- identificación (JEDEC ID)
        (x"4B00000000", 5, 8),                         -- número único de 64 bits
        (x"0300000000", 4, 8));                        -- leer desde la dirección 000000

    type estado_t is (PAUSA, ENVIAR, ENVIANDO, RECIBIR, RECIBIENDO, FIN);
    signal estado : estado_t := PAUSA;
    signal orden  : natural range 0 to 3 := 0;
    signal n      : natural range 0 to 8 := 0;
    signal reloj  : natural range 0 to ESPERA - 1 := 0;
    signal cola   : std_logic_vector(39 downto 0) := (others => '0');
    signal guardado : datos_t := (others => '0');
    signal empezar, hecho : std_logic := '0';
    signal envia, recibe : std_logic_vector(7 downto 0) := x"00";
    signal cs     : std_logic := '1';
    signal salta  : natural range 0 to RELLENO := 0;
begin
    u_spi : entity work.spi generic map (MEDIO => MEDIO)
        port map (clk => clk, empezar => empezar, envia => envia, recibe => recibe, listo => hecho,
                  sclk => sclk, mosi => mosi, miso => miso);
    cs_n  <= cs;
    direccion <= to_unsigned(salta, 16);
    datos <= guardado;
    listo <= '1' when estado = FIN else '0';

    process (clk)
    begin
        if rising_edge(clk) then
            empezar <= '0';
            case estado is
                when PAUSA =>                          -- un respiro con la Flash sin seleccionar
                    cs <= '1';
                    if reloj = ESPERA - 1 then
                        reloj  <= 0;
                        cola   <= ORDENES(orden).envia;
                        n      <= ORDENES(orden).cuantos;
                        estado <= ENVIAR;
                    else
                        reloj <= reloj + 1;
                    end if;
                when ENVIAR =>
                    cs      <= '0';
                    envia   <= cola(39 downto 32);
                    empezar <= '1';
                    estado  <= ENVIANDO;
                when ENVIANDO =>
                    if hecho = '1' then
                        cola <= cola(31 downto 0) & x"00";
                        if n = 1 then
                            n      <= ORDENES(orden).guarda;
                            estado <= RECIBIR;
                        else
                            n      <= n - 1;
                            estado <= ENVIAR;
                        end if;
                    end if;
                when RECIBIR =>
                    if n = 0 then
                        cs <= '1';
                        if orden = 3 then
                            estado <= FIN;
                        else
                            orden  <= orden + 1;
                            estado <= PAUSA;
                        end if;
                    else
                        envia   <= x"00";
                        empezar <= '1';
                        estado  <= RECIBIENDO;
                    end if;
                when RECIBIENDO =>
                    if hecho = '1' then
                        -- Del contenido se salta el relleno: los FF del principio no dicen nada
                        if orden = 3 and n = ORDENES(3).guarda and recibe = x"FF" and salta /= RELLENO then
                            salta <= salta + 1;
                        else
                            guardado <= guardado(guardado'high - 8 downto 0) & recibe;
                            n        <= n - 1;
                        end if;
                        estado   <= RECIBIR;
                    end if;
                when FIN =>
                    if repetir = '1' then
                        orden  <= 0;
                        salta  <= 0;
                        estado <= PAUSA;
                    end if;
            end case;
        end if;
    end process;
end architecture;
