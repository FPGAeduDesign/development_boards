-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 15 · Teclado matricial 4x4: cada tecla sale en el display y por UART
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity teclado is
    generic (
        CICLOS_FASE   : positive := CLK_HZ / 100_000;    -- 10 us por fila
        CICLOS_VUELTA : positive := CLK_HZ / 1_000;      -- una lectura por milisegundo
        VUELTAS       : positive := 10;                  -- 10 ms de antirrebote
        CICLOS_DIGITO : positive := CLK_HZ / 800;
        CICLOS_BIT    : positive := CLK_HZ / 115_200
    );
    port (
        clk   : in    std_logic;
        fila  : out   std_logic_vector(3 downto 0);     -- en alto la fila que se lee
        col   : in    std_logic_vector(2 downto 0);     -- columnas 1 a 3, con pull-down
        col4  : inout std_logic;                        -- columna 4 y segmento A comparten pin
        seg   : out   std_logic_vector(6 downto 0);     -- segmentos B a DP
        dig   : out   std_logic_vector(3 downto 0);
        tx    : out   std_logic
    );
end entity;

architecture estructural of teclado is
    signal activa, columna          : std_logic_vector(3 downto 0);
    signal leyendo, nueva          : std_logic;
    signal tecla                   : natural range 0 to 15;
    signal segmentos               : std_logic_vector(7 downto 0);
    signal pendiente, listo        : std_logic;
    signal dato, letra             : std_logic_vector(7 downto 0);

begin
    columna <= to_x01(col4 & col);

    u_matriz : entity work.matriz
        generic map (CICLOS_FASE => CICLOS_FASE, CICLOS_VUELTA => CICLOS_VUELTA, VUELTAS => VUELTAS)
        port map (clk => clk, columna => columna, fila => activa, leyendo => leyendo,
                  nueva => nueva, tecla => tecla);

    -- Lógica positiva. Las filas manejan siempre alto o bajo: los pines 43 y 42 no se
    -- sueltan bien con 'Z' (son MODE0 y MODE1).
    -- Fuera de la lectura, las filas copian el segmento A: si se mantiene una tecla de la
    -- columna 4, une su fila con el pin de ese segmento y así las dos valen lo mismo.
    fila <= activa when leyendo = '1' else (others => segmentos(0));

    u_pantalla : entity work.pantalla
        generic map (CICLOS_DIGITO => CICLOS_DIGITO)
        port map (clk => clk, apagar => leyendo, nueva => nueva, tecla => tecla, seg => segmentos, dig => dig);

    seg  <= segmentos(7 downto 1);       -- el segmento A sale por col4
    col4 <= 'Z' when leyendo = '1' else segmentos(0);

    u_letra : entity work.letra_ascii
        port map (tecla => tecla, letra => letra);

    u_envio : entity work.envio
        port map (clk => clk, nueva => nueva, letra => letra, listo => listo, enviar => pendiente, dato => dato);

    u_tx : entity work.transmisor
        generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => clk, enviar => pendiente, dato => dato, listo => listo, tx => tx);
end architecture;
