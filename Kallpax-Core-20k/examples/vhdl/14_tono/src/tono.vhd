-- FPGAeduDesign · Kallpax Core-20k
-- 14 · Tono: cada interruptor suena una nota, de Do (SW1) a Do (SW8) (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity tono is
    port (
        clk                     : in  std_logic;
        sw                      : in  std_logic_vector(7 downto 0);  -- SW1 es el bit 0
        bclk, lrclk, din        : out std_logic;
        sd_mode                 : out std_logic;       -- '0' apaga el amplificador
        led                     : out std_logic_vector(7 downto 0)
    );
end entity;

architecture estructural of tono is
    constant VOLUMEN : natural := 1500;                -- de 0 a 32767: súbelo con cuidado
    type pasos_t is array (0 to 7) of natural;
    -- paso = frecuencia x 2^24 / 48828,125   (Do Re Mi Fa Sol La Si Do)
    constant PASOS : pasos_t := (89895, 100901, 113260, 119995, 134690, 151183, 169696, 179787);
    signal sw_1, sw_2 : std_logic_vector(7 downto 0) := (others => '0');
    signal fase       : unsigned(23 downto 0) := (others => '0');
    signal muestra    : signed(15 downto 0) := (others => '0');
    signal nueva      : std_logic;
    signal suena      : std_logic := '0';
    signal paso       : natural range 0 to 179787 := 0;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sw_1  <= sw;                               -- sincroniza los interruptores
            sw_2  <= sw_1;
            suena <= '0';
            paso  <= 0;
            for i in 7 downto 0 loop                   -- si hay varios, manda el de la izquierda
                if sw_2(i) = '1' then
                    suena <= '1';
                    paso  <= PASOS(i);
                end if;
            end loop;
            if nueva = '1' then                        -- onda cuadrada
                fase <= fase + paso;
                if suena = '0' then
                    muestra <= (others => '0');
                elsif fase(23) = '0' then
                    muestra <= to_signed(VOLUMEN, 16);
                else
                    muestra <= to_signed(-VOLUMEN, 16);
                end if;
            end if;
        end if;
    end process;

    u_i2s : entity work.i2s
        port map (clk => clk, muestra => muestra, nueva => nueva, bclk => bclk, lrclk => lrclk, din => din);

    sd_mode <= suena;
    led     <= sw_2;
end architecture;
