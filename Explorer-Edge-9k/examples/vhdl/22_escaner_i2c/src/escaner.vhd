-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 22 · Escáner I2C: pregunta en cada dirección de los dos buses quién está
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity escaner is
    generic (
        CUARTO          : positive := CLK_HZ / 400_000;    -- I2C a unos 100 kHz
        CICLOS_BIT      : positive := CLK_HZ / 115_200;
        CICLOS_PAUSA    : positive := CLK_HZ;              -- cada resultado en el display
        CICLOS_REFRESCO : positive := CLK_HZ / 1_000
    );
    port (
        clk      : in    std_logic;
        oled_scl : inout std_logic;
        oled_sda : inout std_logic;
        adc_scl  : inout std_logic;
        adc_sda  : inout std_logic;
        tx       : out   std_logic;
        seg      : out   std_logic_vector(7 downto 0);
        dig      : out   std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of escaner is
    constant PRIMERA : natural := 16#08#;             -- fuera de este rango están reservadas
    constant ULTIMA  : natural := 16#77#;

    type estado_t is (CABECERA, LIBERAR, SOLTAR, INICIO, DIRECCION, PARADA, MIRAR, SIGUIENTE, MOSTRAR);
    signal estado : estado_t := CABECERA;

    signal bus_adc : std_logic := '0';
    signal dir     : unsigned(6 downto 0) := to_unsigned(PRIMERA, 7);
    signal hay     : std_logic := '0';                -- algo contestó en este bus

    signal guardar, enseniar, visto : std_logic;

    signal pedir                  : std_logic := '0';
    signal pedir_oled, pedir_adc  : std_logic;
    signal op                     : std_logic_vector(1 downto 0) := "00";
    signal byte                   : std_logic_vector(7 downto 0);
    signal listo, nack            : std_logic;
    signal listo_oled, listo_adc  : std_logic;
    signal nack_oled, nack_adc    : std_logic;

    signal imprimir               : std_logic := '0';
    signal linea                  : natural range 0 to 2 := 0;
    signal libre, enviar, listo_tx : std_logic;
    signal dato                   : std_logic_vector(7 downto 0);
    signal patron                 : std_logic_vector(31 downto 0);

begin
    pedir_oled <= pedir and not bus_adc;
    pedir_adc  <= pedir and bus_adc;
    listo      <= listo_adc when bus_adc = '1' else listo_oled;
    nack       <= nack_adc  when bus_adc = '1' else nack_oled;
    byte       <= std_logic_vector(dir) & '0';        -- dirección + escribir

    u_oled : entity work.i2c
        generic map (CUARTO => CUARTO, FUERTE => true)
        port map (clk => clk, pedir => pedir_oled, op => op, dato => byte, ack => '0',
                  listo => listo_oled, leido => open, nack => nack_oled,
                  scl => oled_scl, sda => oled_sda);

    u_adc : entity work.i2c
        generic map (CUARTO => CUARTO)
        port map (clk => clk, pedir => pedir_adc, op => op, dato => byte, ack => '0',
                  listo => listo_adc, leido => open, nack => nack_adc,
                  scl => adc_scl, sda => adc_sda);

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
            guardar  <= '0';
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
                            guardar  <= '1';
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
                        elsif bus_adc = '0' then
                            bus_adc <= '1';
                            estado  <= CABECERA;
                        else
                            estado <= MOSTRAR;
                        end if;
                    end if;
                when MOSTRAR =>
                    if visto = '1' then              -- ya pasaron todos: volver a buscar
                        bus_adc <= '0';
                        estado  <= CABECERA;
                    end if;
            end case;
        end if;
    end process;

    enseniar <= '1' when estado = MOSTRAR else '0';

    u_resultados : entity work.resultados
        generic map (CICLOS_PAUSA => CICLOS_PAUSA)
        port map (clk => clk, guardar => guardar, bus_adc => bus_adc, dir => dir,
                  mostrar => enseniar, visto => visto, patron => patron);

    u_informe : entity work.informe
        port map (clk => clk, imprimir => imprimir, linea => linea, bus_adc => bus_adc, dir => dir,
                  libre => libre, listo_tx => listo_tx, enviar => enviar, dato => dato);

    u_tx : entity work.transmisor
        generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => clk, enviar => enviar, dato => dato, listo => listo_tx, tx => tx);

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, patron => patron, seg => seg, dig => dig);
end architecture;
