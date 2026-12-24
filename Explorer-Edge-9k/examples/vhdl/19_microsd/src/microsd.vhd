-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 19 · microSD: tipo de tarjeta en el display y sector 0 por UART (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity microsd is
    generic (
        LENTO           : positive := CLK_HZ / 800_000;   -- 400 kHz al iniciar
        RAPIDO          : positive := 4;                  -- unos 3,4 MHz después
        CICLOS_PAUSA    : positive := CLK_HZ / 2;
        CICLOS_BIT      : positive := CLK_HZ / 115_200;
        CICLOS_REBOTE   : positive := CLK_HZ / 50;
        CICLOS_REFRESCO : positive := CLK_HZ / 1000
    );
    port (
        clk     : in  std_logic;
        sw      : in  std_logic_vector(1 downto 0);       -- DIP 1: firma, DIP 2: primeros bytes
        btn     : in  std_logic;                          -- SW1: volver a leer
        sd_cs   : out std_logic;
        sd_clk  : out std_logic;
        sd_mosi : out std_logic;
        sd_miso : in  std_logic;
        tx      : out std_logic;
        seg     : out std_logic_vector(7 downto 0);
        dig     : out std_logic_vector(3 downto 0)
    );
end entity;

architecture estructural of microsd is
    signal repetir, correcto, correcto_a, escribir : std_logic := '0';
    signal empezar   : std_logic;
    signal tipo      : std_logic_vector(1 downto 0);
    signal fallo     : std_logic_vector(7 downto 0);
    signal direccion : unsigned(8 downto 0);
    signal byte      : std_logic_vector(7 downto 0);
    signal primeros  : std_logic_vector(31 downto 0);
    signal firma     : std_logic_vector(15 downto 0);
    signal estado_n  : std_logic_vector(15 downto 0);
    signal num       : std_logic_vector(15 downto 0);
begin
    u_boton : entity work.antirrebote
        generic map (CICLOS_ESTABLE => CICLOS_REBOTE)
        port map (clk => clk, boton => btn, estado => open, pulso => repetir);

    u_sd : entity work.sd
        generic map (LENTO => LENTO, RAPIDO => RAPIDO, CICLOS_PAUSA => CICLOS_PAUSA)
        port map (clk => clk, repetir => repetir, tipo => tipo, fallo => fallo, correcto => correcto,
                  escribir => escribir, direccion => direccion, byte => byte,
                  cs_n => sd_cs, sck => sd_clk, mosi => sd_mosi, miso => sd_miso);

    process (clk)
    begin
        if rising_edge(clk) then
            correcto_a <= correcto;
        end if;
    end process;
    empezar <= correcto and not correcto_a;

    u_volcado : entity work.volcado
        generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => clk, escribir => escribir, direccion => direccion, byte => byte, empezar => empezar,
                  primeros => primeros, firma => firma, tx => tx);

    -- 000t: tarjeta leída, de tipo t.  E0pr: falló la orden p con respuesta r
    estado_n <= x"000" & "00" & tipo when correcto = '1' else
                x"E0" & fallo        when fallo /= x"00" else
                x"0000";
    num <= firma                  when sw = "01" else
           primeros(31 downto 16) when sw = "10" else
           primeros(15 downto 0)  when sw = "11" else
           estado_n;

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, num => num, seg => seg, dig => dig);
end architecture;
