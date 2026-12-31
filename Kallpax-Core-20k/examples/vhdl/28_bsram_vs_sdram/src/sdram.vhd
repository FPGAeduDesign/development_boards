-- FPGAeduDesign · Kallpax Core-20k
-- 28 · Controlador de la SDRAM: lee o escribe bloques de 64 palabras de 32 bits, con refresco
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

-- Abrir una fila cuesta varios ciclos. Al pedir 64 columnas seguidas de la misma fila se pierde poco
-- tiempo: 64 palabras tardan unos 75 ciclos, y una por una tardarían unos 500.

entity sdram is
    generic (
        ARRANQUE : positive := SDRAM_HZ / 5_000;           -- 200 us antes de empezar
        REFRESCO : positive := SDRAM_HZ / 133_333          -- una fila cada 7,5 us
    );
    port (
        clk      : in    std_logic;
        -- Mantener 'pide' hasta que 'hecho' dé un pulso
        pide     : in    std_logic;
        escribir : in    std_logic;
        bloque   : in    unsigned(14 downto 0);            -- banco (2), fila (11) y cuarto de fila (2)
        hecho    : out   std_logic := '0';
        ind_e    : out   unsigned(5 downto 0);             -- palabra que se va a escribir
        dato_e   : in    std_logic_vector(31 downto 0);    -- llega un ciclo después de ind_e
        vale_s   : out   std_logic := '0';                        -- '1' con cada palabra leída
        ind_s    : out   unsigned(5 downto 0);
        dato_s   : out   std_logic_vector(31 downto 0);
        -- Lado de la memoria
        sd_clk, sd_cke, sd_cs_n, sd_ras_n, sd_cas_n, sd_wen_n : out std_logic;
        sd_dqm   : out   std_logic_vector(3 downto 0);
        sd_addr  : out   std_logic_vector(10 downto 0);
        sd_ba    : out   std_logic_vector(1 downto 0);
        sd_dq    : inout std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of sdram is
    -- Salida de doble flanco: el recurso de la FPGA para sacar un reloj sin retrasarlo
    component ODDR
        port (D0, D1, TX, CLK : in std_logic; Q0, Q1 : out std_logic);
    end component;

    -- Órdenes: RAS, CAS, WE
    constant NADA     : std_logic_vector(2 downto 0) := "111";
    constant ACTIVAR  : std_logic_vector(2 downto 0) := "011";   -- abre una fila
    constant LEER     : std_logic_vector(2 downto 0) := "101";
    constant ESCRIBE  : std_logic_vector(2 downto 0) := "100";
    constant CERRAR   : std_logic_vector(2 downto 0) := "010";   -- precarga
    constant REFRESCA : std_logic_vector(2 downto 0) := "001";
    constant MODO     : std_logic_vector(2 downto 0) := "000";

    type estado_t is (ENCENDIDO, INI_REF1, INI_REF2, INI_MODO, LIBRE, COLUMNAS, CIERRE, FIN);
    type indices_t is array (0 to 2) of unsigned(5 downto 0);
    signal estado    : estado_t := ENCENDIDO;
    signal espera    : natural range 0 to ARRANQUE := ARRANQUE;
    signal reloj_ref : natural range 0 to REFRESCO - 1 := 0;
    signal toca      : std_logic := '0';
    signal orden_s   : std_logic_vector(2 downto 0) := NADA;
    signal salida    : std_logic_vector(31 downto 0) := (others => '0');
    signal conduce   : std_logic := '0';
    signal abajo     : std_logic_vector(31 downto 0);      -- el bus visto en el flanco de bajada
    signal i, i0     : unsigned(5 downto 0) := (others => '0');
    signal v0        : std_logic := '0';
    signal viaje     : std_logic_vector(2 downto 0) := "000";    -- lecturas en camino
    signal indices   : indices_t := (others => (others => '0'));
begin
    -- La memoria usa el reloj invertido: cuando lee, las señales llevan medio ciclo estables
    u_reloj : ODDR port map (D0 => '0', D1 => '1', TX => '0', CLK => clk, Q0 => sd_clk, Q1 => open);
    sd_cke   <= '1';
    sd_cs_n  <= '0';
    sd_dqm   <= "0000";
    sd_ras_n <= orden_s(2);
    sd_cas_n <= orden_s(1);
    sd_wen_n <= orden_s(0);
    sd_dq    <= salida when conduce = '1' else (others => 'Z');
    ind_e    <= i;

    -- El dato llega dos ciclos y medio después de la orden (medido en la placa)
    process (clk)
    begin
        if falling_edge(clk) then
            abajo <= sd_dq;
        end if;
    end process;

    process (clk)
    begin
        if rising_edge(clk) then
            orden_s <= NADA;
            conduce <= '0';
            hecho   <= '0';
            v0      <= '0';

            if reloj_ref = REFRESCO - 1 then
                reloj_ref <= 0;
                toca      <= '1';
            else
                reloj_ref <= reloj_ref + 1;
            end if;

            if espera /= 0 then
                espera <= espera - 1;
            else
                case estado is
                    when ENCENDIDO =>                      -- cerrar todos los bancos
                        orden_s <= CERRAR;
                        sd_addr <= (10 => '1', others => '0');
                        espera  <= 2;
                        estado  <= INI_REF1;
                    when INI_REF1 =>
                        orden_s <= REFRESCA; espera <= 4; estado <= INI_REF2;
                    when INI_REF2 =>
                        orden_s <= REFRESCA; espera <= 4; estado <= INI_MODO;
                    when INI_MODO =>                       -- latencia CAS 2, ráfaga de 1
                        orden_s <= MODO;
                        sd_addr <= "00000100000";
                        sd_ba   <= "00";
                        espera  <= 2;
                        estado  <= LIBRE;
                    when LIBRE =>
                        if toca = '1' then
                            orden_s <= REFRESCA;
                            toca    <= '0';
                            espera  <= 4;
                        elsif pide = '1' then
                            orden_s <= ACTIVAR;
                            sd_ba   <= std_logic_vector(bloque(14 downto 13));
                            sd_addr <= std_logic_vector(bloque(12 downto 2));
                            i       <= (others => '0');
                            espera  <= 1;
                            estado  <= COLUMNAS;
                        end if;
                    when COLUMNAS =>                       -- una columna por ciclo
                        v0 <= '1';
                        i  <= i + 1;
                        if i = 63 then
                            espera <= 4;
                            estado <= CIERRE;
                        end if;
                    when CIERRE =>
                        orden_s <= CERRAR;
                        sd_addr <= (10 => '1', others => '0');
                        espera  <= 1;
                        estado  <= FIN;
                    when FIN =>
                        hecho  <= '1';
                        espera <= 2;
                        estado <= LIBRE;
                end case;
            end if;

            -- La orden sale un ciclo después de elegir la columna, junto con el dato si es escritura
            i0 <= i;
            if v0 = '1' then
                sd_addr <= "000" & std_logic_vector(bloque(1 downto 0)) & std_logic_vector(i0);
                if escribir = '1' then
                    orden_s <= ESCRIBE;
                    salida  <= dato_e;
                    conduce <= '1';
                else
                    orden_s <= LEER;
                end if;
            end if;

            viaje   <= viaje(1 downto 0) & (v0 and not escribir);
            indices <= i0 & indices(0 to 1);
            vale_s  <= viaje(2);
            ind_s   <= indices(2);
            dato_s  <= abajo;
        end if;
    end process;
end architecture;
