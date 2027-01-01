-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 24 · Controlador de la PSRAM interna (HyperBus): ráfagas de hasta 64 palabras de 32 bits
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards
--
-- Traducido a VHDL de psram_controller, (c) 2026 Takayuki Nagata, licencia MIT
-- https://github.com/takayuki-nagata/psram_controller

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity psram is
    generic (CLK_HZ : positive);                          -- reloj del controlador; CK va a la mitad
    port (
        clk       : in  std_logic;
        -- lado del usuario
        pedir     : in  std_logic;
        escribir  : in  std_logic;
        dir       : in  unsigned(20 downto 0);            -- palabra de 32 bits (8 MB en total)
        largo     : in  natural range 0 to 63;            -- palabras menos 1; la ráfaga no cruza una fila de 512
        dato_e    : in  std_logic_vector(31 downto 0);
        siguiente : out std_logic;                        -- al escribir: preparar la siguiente palabra
        dato_s    : out std_logic_vector(31 downto 0);
        valido    : out std_logic;                        -- al leer: dato_s tiene una palabra
        listo     : out std_logic;                        -- puede aceptar otra orden
        -- pines internos del chip
        O_psram_ck      : out   std_logic_vector(1 downto 0);
        O_psram_ck_n    : out   std_logic_vector(1 downto 0);
        O_psram_cs_n    : out   std_logic_vector(1 downto 0);
        O_psram_reset_n : out   std_logic_vector(1 downto 0);
        IO_psram_dq     : inout std_logic_vector(15 downto 0);
        IO_psram_rwds   : inout std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of psram is
    constant MHZ      : positive := (CLK_HZ + 999_999) / 1_000_000;
    constant T_RESET  : positive := (400 * MHZ + 999) / 1000;    -- RESET# bajo 400 ns
    constant T_INICIO : positive := 200 * MHZ;                   -- 200 us antes del primer acceso
    constant T_PAUSA  : positive := (36 * MHZ + 999) / 1000;     -- CS# alto entre órdenes

    type estados is (REINICIO, ARRANQUE, LIBRE, ORDEN, LATENCIA, ESCRIBE, LEE, PAUSA);
    signal estado           : estados := REINICIO;
    signal t                : natural range 0 to 16383 := 0;
    signal ca               : std_logic_vector(47 downto 0) := (others => '0');
    signal we               : std_logic := '0';
    signal ajuste           : std_logic := '0';                 -- se está escribiendo el registro de configuración
    signal n                : natural range 0 to 63 := 0;
    signal dato_r, leido    : std_logic_vector(31 downto 0) := (others => '0');
    signal cs_n, rst_n      : std_logic := '0';
    signal ck, ck_en, ck_q  : std_logic := '0';
    signal dq_oe, rwds_oe   : std_logic := '0';
    signal dq               : std_logic_vector(15 downto 0) := (others => '0');
    signal dq_b             : std_logic_vector(15 downto 0) := (others => '0');
    signal par              : natural range 0 to 8191;
    signal impar            : boolean;
begin
    par   <= t / 2;
    impar <= (t mod 2) = 1;
    listo <= '1' when estado = LIBRE else '0';
    siguiente <= '1' when estado = ESCRIBE and not impar and par < n else '0';
    dato_s <= leido;

    process (clk)
        variable orden_v : std_logic_vector(47 downto 0);
    begin
        if rising_edge(clk) then
            valido <= '0';
            case estado is
                when REINICIO =>
                    rst_n <= '0';  cs_n <= '1';  ck_en <= '0';  ck <= '0';
                    if t >= T_RESET then
                        rst_n <= '1';  t <= 0;  estado <= ARRANQUE;
                    else
                        t <= t + 1;
                    end if;

                when ARRANQUE =>
                    if t >= T_INICIO then                  -- registro CR0: ráfagas de 64 palabras (de fábrica, 16)
                        t      <= 0;
                        ca     <= x"600001000000";
                        ajuste <= '1';
                        cs_n   <= '0';  ck_en <= '1';  dq_oe <= '1';
                        dq     <= x"6060";
                        estado <= ORDEN;
                    else
                        t <= t + 1;
                    end if;

                when LIBRE =>                              -- CS# baja y sale el primer byte de la orden
                    cs_n <= '1';  ck_en <= '0';  ck <= '0';  dq_oe <= '0';  rwds_oe <= '0';
                    t <= 0;
                    if pedir = '1' then
                        orden_v := (others => '0');
                        orden_v(47) := not escribir;       -- 1 = leer
                        orden_v(33 downto 22) := std_logic_vector(dir(20 downto 9));
                        orden_v(21 downto 16) := std_logic_vector(dir(8 downto 3));
                        orden_v(2 downto 0)   := std_logic_vector(dir(2 downto 0));
                        ca     <= orden_v;
                        we     <= escribir;
                        dato_r <= dato_e;
                        n      <= largo;
                        cs_n   <= '0';
                        ck_en  <= '1';
                        dq_oe  <= '1';
                        dq     <= orden_v(47 downto 40) & orden_v(47 downto 40);
                        estado <= ORDEN;
                    end if;

                when ORDEN =>                              -- 6 bytes, uno por flanco de CK
                    ck <= not ck;
                    t  <= t + 1;
                    case t is
                        when 0 => null;
                        when 1 => dq <= ca(39 downto 32) & ca(39 downto 32);
                        when 2 => dq <= ca(31 downto 24) & ca(31 downto 24);
                        when 3 => dq <= ca(23 downto 16) & ca(23 downto 16);
                        when 4 => dq <= ca(15 downto 8)  & ca(15 downto 8);
                        when 5 => dq <= ca(7 downto 0)   & ca(7 downto 0);
                        when 6 =>
                            if ajuste = '1' then
                                dq <= x"8F8F";             -- CR0 = 8F1C; se escribe sin latencia
                            else
                                t      <= 0;
                                dq_oe  <= '0';
                                estado <= LATENCIA;
                            end if;
                        when 7 => dq <= x"1C1C";
                        when others =>
                            dq_oe  <= '0';  cs_n <= '1';  ck_en <= '0';  ck <= '0';
                            ajuste <= '0';
                            t      <= 0;
                            estado <= PAUSA;
                    end case;

                when LATENCIA =>                           -- latencia fija de la memoria
                    ck <= not ck;
                    t  <= t + 1;
                    if we = '1' then
                        if t >= 18 then
                            rwds_oe <= '1';                -- RWDS bajo: se escriben los dos bytes
                        end if;
                        if t >= 21 then
                            t <= 0;  dq_oe <= '1';  dq <= dato_r(15 downto 0);
                            estado <= ESCRIBE;
                        end if;
                    elsif t >= 21 then
                        t <= 0;
                        estado <= LEE;
                    end if;

                when ESCRIBE =>
                    ck <= not ck;
                    t  <= t + 1;
                    if not impar then
                        dq <= dato_r(31 downto 16);
                    elsif par < n then
                        dato_r <= dato_e;
                        dq     <= dato_e(15 downto 0);
                    else
                        dq_oe <= '0';  rwds_oe <= '0';  cs_n <= '1';  ck_en <= '0';  ck <= '0';
                        t <= 0;
                        estado <= PAUSA;
                    end if;

                when LEE =>
                    ck <= not ck;
                    t  <= t + 1;
                    if impar and par = n + 1 then
                        cs_n <= '1';  ck_en <= '0';  ck <= '0';
                        t <= 0;
                        estado <= PAUSA;
                    elsif impar then
                        leido(15 downto 0) <= dq_b;
                    elsif t /= 0 then
                        leido(31 downto 16) <= dq_b;
                        valido <= '1';
                        if par = n + 1 then
                            ck_en <= '0';  ck <= '0';
                        end if;
                    end if;

                when PAUSA =>
                    cs_n <= '1';  ck_en <= '0';  ck <= '0';
                    if t >= T_PAUSA then
                        t <= 0;  estado <= LIBRE;
                    else
                        t <= t + 1;
                    end if;
            end case;
        end if;
    end process;

    -- CK cambia en el flanco de bajada: queda centrado respecto a los datos. A 54 MHz el dato leído
    -- tarda casi un ciclo en volver: se toma en el flanco de bajada siguiente
    process (clk)
    begin
        if falling_edge(clk) then
            ck_q <= ck and ck_en;
            dq_b <= IO_psram_dq;
        end if;
    end process;

    O_psram_ck      <= ck_q & ck_q;
    O_psram_ck_n    <= (not ck_q) & (not ck_q);
    O_psram_cs_n    <= cs_n & cs_n;
    O_psram_reset_n <= rst_n & rst_n;
    IO_psram_dq     <= dq when dq_oe = '1' else (others => 'Z');
    IO_psram_rwds   <= "00" when rwds_oe = '1' else "ZZ";
end architecture;
