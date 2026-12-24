-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 16 · Prueba de la PSRAM de 8 MB: resultado en el display y los LED (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity prueba_psram is
    generic (
        RELOJ_HZ        : positive := CLK_HZ;
        ULTIMA          : natural  := 2097136;            -- 8 MB
        CICLOS_REFRESCO : positive := CLK_HZ / 1000
    );
    port (
        clk : in  std_logic;
        sw  : in  std_logic;                              -- DIP 1: forzar errores
        led : out std_logic_vector(1 downto 0);           -- (0) probando, (1) hay errores
        seg : out std_logic_vector(7 downto 0);
        dig : out std_logic_vector(3 downto 0);
        O_psram_ck      : out   std_logic_vector(1 downto 0);   -- pines internos del chip
        O_psram_ck_n    : out   std_logic_vector(1 downto 0);
        O_psram_cs_n    : out   std_logic_vector(1 downto 0);
        O_psram_reset_n : out   std_logic_vector(1 downto 0);
        IO_psram_dq     : inout std_logic_vector(15 downto 0);
        IO_psram_rwds   : inout std_logic_vector(1 downto 0)
    );
end entity;

architecture estructural of prueba_psram is
    signal pedir, escribir, siguiente, valido, listo : std_logic;
    signal dir              : unsigned(20 downto 0);
    signal dato_e, dato_s   : std_logic_vector(31 downto 0);
    signal vueltas, errores : unsigned(15 downto 0);
    signal numero           : std_logic_vector(15 downto 0);
    signal mal              : std_logic;
begin
    u_psram : entity work.psram
        generic map (CLK_HZ => RELOJ_HZ)
        port map (clk => clk, pedir => pedir, escribir => escribir, dir => dir, largo => 15,
                  dato_e => dato_e, siguiente => siguiente, dato_s => dato_s, valido => valido, listo => listo,
                  O_psram_ck => O_psram_ck, O_psram_ck_n => O_psram_ck_n, O_psram_cs_n => O_psram_cs_n,
                  O_psram_reset_n => O_psram_reset_n, IO_psram_dq => IO_psram_dq, IO_psram_rwds => IO_psram_rwds);

    u_probador : entity work.probador
        generic map (ULTIMA => ULTIMA)
        port map (clk => clk, forzar => sw, pedir => pedir, escribir => escribir, dir => dir, dato_e => dato_e,
                  siguiente => siguiente, dato_s => dato_s, valido => valido, listo => listo,
                  vueltas => vueltas, errores => errores);

    mal    <= '0' when errores = 0 else '1';
    numero <= std_logic_vector(vueltas) when mal = '0' else std_logic_vector(errores);
    led    <= mal & vueltas(0);

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, num => numero, seg => seg, dig => dig);
end architecture;
