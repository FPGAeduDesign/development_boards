-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 22 · Escáner I2C: pregunta en cada dirección del bus quién está
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity escaner is
    generic (
        CUARTO       : positive := CLK_HZ / 400_000;    -- I2C a unos 100 kHz
        CICLOS_BIT   : positive := CLK_HZ / 115_200;
        CICLOS_PAUSA : positive := 2 * CLK_HZ           -- espera entre búsquedas
    );
    port (
        clk : in    std_logic;
        scl : inout std_logic;
        sda : inout std_logic;
        tx  : out   std_logic
    );
end entity;

architecture rtl of escaner is
    constant PRIMERA : natural := 16#08#;             -- fuera de este rango están reservadas
    constant ULTIMA  : natural := 16#77#;

    type estado_t is (CABECERA, LIBERAR, SOLTAR, INICIO, DIRECCION, PARADA, MIRAR, SIGUIENTE, ESPERAR);
    signal estado : estado_t := CABECERA;

    signal dir    : unsigned(6 downto 0) := to_unsigned(PRIMERA, 7);
    signal hay    : std_logic := '0';                 -- algo contestó
    signal espera : natural range 0 to CICLOS_PAUSA - 1 := 0;

    signal pedir                  : std_logic := '0';
    signal op                     : std_logic_vector(1 downto 0) := "00";
    signal byte                   : std_logic_vector(7 downto 0);
    signal listo, nack            : std_logic;

    signal imprimir               : std_logic := '0';
    signal linea                  : natural range 0 to 2 := 0;
    signal libre, enviar, listo_tx : std_logic;
    signal dato                   : std_logic_vector(7 downto 0);
begin
    byte <= std_logic_vector(dir) & '0';              -- dirección + escribir

    u_i2c : entity work.i2c
        generic map (CUARTO => CUARTO)
        port map (clk => clk, pedir => pedir, op => op, dato => byte, ack => '0',
                  listo => listo, leido => open, nack => nack, scl => scl, sda => sda);

    bloque : process (clk)
        procedure operar (codigo : std_logic_vector(1 downto 0); despues : estado_t) is
        begin
            if pedir = '1' and listo = '0' then       -- el maestro ya la tomó
                pedir  <= '0';
                estado <= despues;
            elsif listo = '1' then
                pedir <= '1';
                op    <= codigo;
            end if;
        end procedure;
    begin
        if rising_edge(clk) then
            imprimir <= '0';
            case estado is
                when CABECERA =>
                    if libre = '1' then
                        linea    <= 0;
                        imprimir <= '1';
                        dir      <= to_unsigned(PRIMERA, 7);
                        hay      <= '0';
                        estado   <= LIBERAR;
                    end if;
                -- Si un dispositivo quedó a medias (al recargar la FPGA), 9 pulsos y una parada lo sueltan
                when LIBERAR   => operar("10", SOLTAR);
                when SOLTAR    => operar("11", INICIO);
                when INICIO    => operar("00", DIRECCION);
                when DIRECCION => operar("01", PARADA);
                when PARADA    => operar("11", MIRAR);
                when MIRAR =>
                    if listo = '1' then
                        if nack /= '0' then
                            estado <= SIGUIENTE;
                        elsif libre = '1' then
                            linea    <= 1;
                            imprimir <= '1';
                            hay      <= '1';
                            estado   <= SIGUIENTE;
                        end if;
                    end if;
                when SIGUIENTE =>
                    if libre = '1' then
                        if to_integer(dir) /= ULTIMA then
                            dir    <= dir + 1;
                            estado <= INICIO;
                        elsif hay = '0' then
                            linea    <= 2;
                            imprimir <= '1';
                            hay      <= '1';
                        else
                            estado <= ESPERAR;
                        end if;
                    end if;
                when ESPERAR =>
                    if espera = CICLOS_PAUSA - 1 then
                        espera <= 0;
                        estado <= CABECERA;
                    else
                        espera <= espera + 1;
                    end if;
            end case;
        end if;
    end process;

    u_informe : entity work.informe
        port map (clk => clk, imprimir => imprimir, linea => linea, dir => dir,
                  libre => libre, listo_tx => listo_tx, enviar => enviar, dato => dato);

    u_tx : entity work.transmisor
        generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => clk, enviar => enviar, dato => dato, listo => listo_tx, tx => tx);
end architecture;
