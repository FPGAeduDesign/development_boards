-- FPGAeduDesign · Kallpax Core-20k
-- 21 · SDRAM: comprueba los 8 MB de la memoria interna (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity sdram_prueba is
    generic (
        PALABRAS        : positive := 2 ** BITS_DIR;
        PAUSA           : positive := CLK_HZ;
        ARRANQUE        : positive := CLK_HZ / 5_000;
        CUARTO          : positive := CLK_HZ / 1_600_000;  -- I2C a 400 kHz
        CICLOS_ARRANQUE : positive := CLK_HZ / 10
    );
    port (
        clk                : in    std_logic;          -- 100 MHz
        rx                 : in    std_logic;          -- UART: 'e' provoca un error; otro byte pide el informe
        tx                 : out   std_logic;
        oled_scl, oled_sda : inout std_logic;
        led                : out   std_logic_vector(7 downto 0);  -- LD8: hubo errores; LD1-LD7: pasadas
        -- Memoria interna del chip: estos nombres son fijos
        O_sdram_clk, O_sdram_cke, O_sdram_cs_n, O_sdram_ras_n, O_sdram_cas_n, O_sdram_wen_n : out std_logic;
        O_sdram_dqm        : out   std_logic_vector(3 downto 0);
        O_sdram_addr       : out   std_logic_vector(10 downto 0);
        O_sdram_ba         : out   std_logic_vector(1 downto 0);
        IO_sdram_dq        : inout std_logic_vector(31 downto 0)
    );
end entity;

architecture estructural of sdram_prueba is
    component CLKDIV
        generic (DIV_MODE : string);
        port (HCLKIN, RESETN, CALIB : in std_logic; CLKOUT : out std_logic);
    end component;

    constant CICLOS_BIT : positive := CLK_HZ / 115_200;
    signal c50 : std_logic;
    signal pide, escribir, hecho : std_logic;
    signal dir : unsigned(BITS_DIR - 1 downto 0);
    signal dato_e, dato_s : std_logic_vector(31 downto 0);
    signal mascara : std_logic_vector(3 downto 0);
    signal fase : unsigned(1 downto 0);
    signal pasadas : unsigned(15 downto 0);
    signal errores : unsigned(23 downto 0);
    signal binario : unsigned(6 downto 0) := (others => '0');
    signal antes : unsigned(15 downto 0) := (others => '0');
    signal x : unsigned(6 downto 0);
    signal pag : unsigned(2 downto 0);
    signal px : std_logic_vector(7 downto 0);
    signal nuevo, listo : std_logic;
    signal recibido : std_logic_vector(7 downto 0);
    signal falla, enviar : std_logic := '0';
    signal informe : std_logic_vector(47 downto 0) := (others => '0');
    signal quedan : natural range 0 to 6 := 0;
begin
    u_div : CLKDIV
        generic map (DIV_MODE => "2")
        port map (HCLKIN => clk, RESETN => '1', CALIB => '0', CLKOUT => c50);

    u_sdram : entity work.sdram
        generic map (ARRANQUE => ARRANQUE)
        port map (clk => c50, pide => pide, escribir => escribir, dir => dir, dato_e => dato_e, mascara => mascara,
                  hecho => hecho, dato_s => dato_s,
                  sd_clk => O_sdram_clk, sd_cke => O_sdram_cke, sd_cs_n => O_sdram_cs_n, sd_ras_n => O_sdram_ras_n,
                  sd_cas_n => O_sdram_cas_n, sd_wen_n => O_sdram_wen_n, sd_dqm => O_sdram_dqm, sd_addr => O_sdram_addr,
                  sd_ba => O_sdram_ba, sd_dq => IO_sdram_dq);

    u_probador : entity work.probador
        generic map (PALABRAS => PALABRAS, PAUSA => PAUSA)
        port map (clk => c50, falla => falla, pide => pide, escribir => escribir, dir => dir, dato_e => dato_e,
                  mascara => mascara, hecho => hecho, dato_s => dato_s, fase => fase, pasadas => pasadas, errores => errores);

    u_pantalla : entity work.pantalla
        port map (clk => c50, x => x, pag => pag, fase => fase, avance => dir(BITS_DIR - 1 downto BITS_DIR - 7),
                  pasadas => pasadas, errores => errores, px => px);

    u_oled : entity work.oled
        generic map (CUARTO => CUARTO, CICLOS_ARRANQUE => CICLOS_ARRANQUE)
        port map (clk => c50, x => x, pag => pag, px => px, scl => oled_scl, sda => oled_sda);

    u_rx : entity work.receptor generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => c50, rx => rx, dato => recibido, nuevo => nuevo);
    u_tx : entity work.transmisor generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => c50, enviar => enviar, dato => informe(47 downto 40), listo => listo, tx => tx);

    led(6 downto 0) <= std_logic_vector(binario);
    led(7)          <= '0' when errores = 0 else '1';

    process (c50)
    begin
        if rising_edge(c50) then
            antes <= pasadas;
            if antes /= pasadas then
                binario <= binario + 1;
            end if;

            falla <= '0';
            if nuevo = '1' then
                if recibido = x"65" then               -- 'e'
                    falla <= '1';
                else                                   -- informe: pasadas (BCD), errores (BCD), fase
                    informe <= std_logic_vector(pasadas) & std_logic_vector(errores) & "000000" & std_logic_vector(fase);
                    quedan  <= 6;
                end if;
            end if;
            if enviar = '1' and listo = '1' then
                enviar  <= '0';
                informe <= informe(39 downto 0) & x"00";
                quedan  <= quedan - 1;
            elsif enviar = '0' and quedan /= 0 and listo = '1' then
                enviar <= '1';
            end if;
        end if;
    end process;
end architecture;
