-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 22 · Resultados: guarda quién contestó y lo muestra, uno por uno, en el display
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity resultados is
    generic (CICLOS_PAUSA : positive);                -- tiempo de cada resultado
    port (
        clk     : in  std_logic;
        guardar : in  std_logic;                      -- pulso: anotar un dispositivo
        bus_adc : in  std_logic;
        dir     : in  unsigned(6 downto 0);
        mostrar : in  std_logic;                      -- '1' mientras no se busca
        visto   : out std_logic;                      -- pulso: ya se mostraron todos
        patron  : out std_logic_vector(31 downto 0) := x"40404040"  -- segmentos de los 4 dígitos
    );
end entity;

architecture rtl of resultados is
    constant MAXIMO : positive := 8;

    type lista_t is array (0 to MAXIMO - 1) of unsigned(7 downto 0);  -- bus & dirección
    signal lista  : lista_t := (others => (others => '0'));
    signal total  : natural range 0 to MAXIMO := 0;
    signal turno  : natural range 0 to MAXIMO - 1 := 0;
    signal espera : natural range 0 to CICLOS_PAUSA - 1 := 0;
    signal fin    : std_logic := '0';

    function segmentos (v : unsigned(3 downto 0)) return std_logic_vector is
        type tabla_t is array (0 to 15) of std_logic_vector(7 downto 0);
        constant TABLA : tabla_t := (
            x"3F", x"06", x"5B", x"4F", x"66", x"6D", x"7D", x"07",
            x"7F", x"6F", x"77", x"7C", x"39", x"5E", x"79", x"71");
    begin
        return TABLA(to_integer(v));
    end function;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            fin <= '0';
            if guardar = '1' and total < MAXIMO then
                lista(total) <= bus_adc & dir;
                total        <= total + 1;
            end if;
            if mostrar = '0' then
                turno  <= 0;
                espera <= 0;
            elsif fin = '0' then
                if espera /= CICLOS_PAUSA - 1 then
                    espera <= espera + 1;
                else
                    espera <= 0;
                    if turno + 1 < total then
                        turno <= turno + 1;
                    else
                        total <= 0;                   -- la próxima búsqueda empieza de cero
                        fin   <= '1';
                    end if;
                end if;
            end if;
        end if;
    end process;

    visto <= fin;

    -- "1. 3C" = header OLED, "2. 48" = bus del ADC, "----" = no hay nada.
    -- Mientras se vuelve a buscar se deja lo último, para que no parpadee.
    process (clk)
    begin
        if rising_edge(clk) then
            if mostrar = '1' and fin = '0' then
                if total = 0 then
                    patron <= x"40404040";
                else
                    patron <= (segmentos("00" & lista(turno)(7) & not lista(turno)(7)) or x"80") & x"00" &
                              segmentos("0" & lista(turno)(6 downto 4)) & segmentos(lista(turno)(3 downto 0));
                end if;
            end if;
        end if;
    end process;
end architecture;
