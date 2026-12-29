-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 15 · Guarda las cuatro últimas teclas y las muestra por turnos en el display
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pantalla is
    generic (CICLOS_DIGITO : positive);
    port (
        clk    : in  std_logic;
        apagar : in  std_logic;                        -- '1' mientras se lee el teclado
        nueva  : in  std_logic;
        tecla  : in  natural range 0 to 15;
        seg    : out std_logic_vector(7 downto 0);     -- DP G F E D C B A
        dig    : out std_logic_vector(3 downto 0)      -- (0) = DIG1, el de la izquierda
    );
end entity;

architecture rtl of pantalla is
    type simbolos_t is array (0 to 15) of std_logic_vector(7 downto 0);
    constant SIMBOLO : simbolos_t := (                  -- en el orden del teclado
        x"06", x"5B", x"4F", x"77",                     -- 1 2 3 A
        x"66", x"6D", x"7D", x"7C",                     -- 4 5 6 b
        x"07", x"7F", x"6F", x"39",                     -- 7 8 9 C
        x"00", x"3F", x"76", x"5E");                    -- * 0 # d
    type digitos_t is array (0 to 3) of std_logic_vector(7 downto 0);
    signal texto : digitos_t := (others => x"00");
    signal d     : natural range 0 to 3 := 0;
    signal t     : natural range 0 to CICLOS_DIGITO - 1 := 0;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if nueva = '1' then
                if tecla = 12 then                      -- '*' borra
                    texto <= (others => x"00");
                else                                    -- entra por la derecha
                    texto <= (texto(1), texto(2), texto(3), SIMBOLO(tecla));
                end if;
            end if;
            if t /= CICLOS_DIGITO - 1 then
                t <= t + 1;
            else
                t <= 0;
                if d = 3 then d <= 0; else d <= d + 1; end if;
            end if;
        end if;
    end process;

    seg <= texto(d);
    dig <= "0000" when apagar = '1' else
           "0001" when d = 0 else "0010" when d = 1 else "0100" when d = 2 else "1000";
end architecture;
