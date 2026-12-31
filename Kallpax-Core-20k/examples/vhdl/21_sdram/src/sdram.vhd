-- FPGAeduDesign · Kallpax Core-20k
-- 21 · Controlador de la SDRAM: un acceso de 32 bits cada vez, con refresco
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity sdram is
    generic (
        ARRANQUE : positive := CLK_HZ / 5_000;         -- 200 us antes de empezar
        REFRESCO : positive := CLK_HZ / 133_333        -- una fila cada 7,5 us
    );
    port (
        clk      : in    std_logic;
        -- Lado del usuario: mantener 'pide' hasta que 'hecho' dé un pulso
        pide     : in    std_logic;
        escribir : in    std_logic;
        dir      : in    unsigned(BITS_DIR - 1 downto 0);
        dato_e   : in    std_logic_vector(31 downto 0);
        mascara  : in    std_logic_vector(3 downto 0);    -- '1' = ese byte no se escribe
        hecho    : out   std_logic;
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

    type estado_t is (ENCENDIDO, INI_REF1, INI_REF2, INI_MODO, LIBRE, ABIERTA, ORDEN, LEE1, LEE2, LEE3);
    signal estado : estado_t := ENCENDIDO;
    signal espera : natural range 0 to ARRANQUE := ARRANQUE;
    signal reloj_ref : natural range 0 to REFRESCO - 1 := 0;
    signal toca   : std_logic := '0';
    signal orden_s : std_logic_vector(2 downto 0) := NADA;
    signal salida : std_logic_vector(31 downto 0) := (others => '0');
    signal conduce : std_logic := '0';
    signal abajo : std_logic_vector(31 downto 0);        -- el bus visto en el flanco de bajada
begin
    -- La memoria usa el reloj invertido: cuando lee, las señales llevan medio ciclo estables
    u_reloj : ODDR port map (D0 => '0', D1 => '1', TX => '0', CLK => clk, Q0 => sd_clk, Q1 => open);
    sd_cke  <= '1';
    sd_cs_n <= '0';
    sd_ras_n <= orden_s(2);
    sd_cas_n <= orden_s(1);
    sd_wen_n <= orden_s(0);
    sd_dq <= salida when conduce = '1' else (others => 'Z');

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
                    when ENCENDIDO =>                        -- cerrar todos los bancos
                        orden_s <= CERRAR;
                        sd_addr <= (10 => '1', others => '0');
                        sd_dqm  <= "0000";
                        espera  <= 2;
                        estado  <= INI_REF1;
                    when INI_REF1 =>
                        orden_s <= REFRESCA; espera <= 4; estado <= INI_REF2;
                    when INI_REF2 =>
                        orden_s <= REFRESCA; espera <= 4; estado <= INI_MODO;
                    when INI_MODO =>                         -- latencia CAS 2, ráfaga de 1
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
                            sd_ba   <= std_logic_vector(dir(20 downto 19));
                            sd_addr <= std_logic_vector(dir(18 downto 8));
                            espera  <= 1;
                            estado  <= ABIERTA;
                        end if;
                    when ABIERTA =>                          -- columna, con cierre automático (A10)
                        sd_addr <= "100" & std_logic_vector(dir(7 downto 0));
                        if escribir = '1' then
                            orden_s <= ESCRIBE;
                            sd_dqm  <= mascara;
                            salida  <= dato_e;
                            conduce <= '1';
                            estado  <= ORDEN;
                        else
                            orden_s <= LEER;
                            sd_dqm  <= "0000";
                            estado  <= LEE1;
                        end if;
                    when ORDEN =>                            -- la escritura ya salió
                        hecho  <= '1';
                        espera <= 3;
                        estado <= LIBRE;
                    when LEE1 =>
                        estado <= LEE2;
                    when LEE2 =>
                        estado <= LEE3;
                    when LEE3 =>
                        dato_s <= abajo;
                        hecho  <= '1';
                        espera <= 2;
                        estado <= LIBRE;
                end case;
            end if;
        end if;
    end process;
end architecture;
