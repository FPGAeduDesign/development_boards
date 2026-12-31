-- FPGAeduDesign · Kallpax Core-20k
-- 16 · Sonido: genera la nota pedida y la envía al amplificador (I2S) y a la PC (UART)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity sonido is
    generic (
        BAUDIOS      : positive := 115_200;
        CICLOS_AUDIO : positive := CLK_HZ / 8_000     -- 8000 muestras por segundo hacia la PC
    );
    port (
        clk              : in  std_logic;
        nota             : in  natural range 0 to 7;   -- 0 = Do ... 7 = Do agudo
        suena            : in  std_logic;
        tx               : out std_logic;              -- audio hacia la PC
        bclk, lrclk, din : out std_logic;
        sd_mode          : out std_logic               -- '0' apaga el amplificador
    );
end entity;

architecture estructural of sonido is
    constant VOLUMEN : natural := 1500;                -- de 0 a 8000: súbelo con cuidado
    type pasos_t is array (0 to 7) of natural;
    -- paso = frecuencia x 2^24 / 48828,125   (Do Re Mi Fa Sol La Si Do)
    constant PASOS : pasos_t := (89895, 100901, 113260, 119995, 134690, 151183, 169696, 179787);
    signal fase    : unsigned(23 downto 0) := (others => '0');
    signal paso    : natural range 0 to 179787 := 0;
    signal muestra : signed(15 downto 0) := (others => '0');
    signal nueva   : std_logic;
    signal enviar  : std_logic := '0';
    signal cuenta  : natural range 0 to CICLOS_AUDIO - 1 := 0;
    signal audio   : std_logic_vector(7 downto 0) := x"80";  -- 128 = silencio
begin
    process (clk)
    begin
        if rising_edge(clk) then
            paso <= PASOS(nota);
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

            enviar <= '0';                             -- la misma señal, en 8 bits sin signo
            if cuenta = CICLOS_AUDIO - 1 then
                cuenta <= 0;
                enviar <= '1';
                audio  <= std_logic_vector(to_unsigned(128 + to_integer(muestra) / 64, 8));
            else
                cuenta <= cuenta + 1;
            end if;
        end if;
    end process;

    u_i2s : entity work.i2s
        port map (clk => clk, muestra => muestra, nueva => nueva, bclk => bclk, lrclk => lrclk, din => din);

    u_tx : entity work.transmisor
        generic map (CICLOS_BIT => CLK_HZ / BAUDIOS)
        port map (clk => clk, enviar => enviar, dato => audio, listo => open, tx => tx);

    sd_mode <= suena;
end architecture;
