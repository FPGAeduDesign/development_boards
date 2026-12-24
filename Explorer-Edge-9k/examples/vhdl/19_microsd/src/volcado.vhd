-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 19 · Guarda el sector y lo envía por UART en hexadecimal, 16 bytes por línea
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity volcado is
    generic (CICLOS_BIT : positive);
    port (
        clk        : in  std_logic;
        escribir   : in  std_logic;
        direccion  : in  unsigned(8 downto 0);
        byte       : in  std_logic_vector(7 downto 0);
        empezar    : in  std_logic;                      -- pulso: el sector ya está completo
        primeros   : out std_logic_vector(31 downto 0);  -- bytes 0 a 3
        firma      : out std_logic_vector(15 downto 0);  -- bytes 510 y 511
        tx         : out std_logic
    );
end entity;

architecture rtl of volcado is
    type ram_t is array (0 to 511) of std_logic_vector(7 downto 0);
    signal ram          : ram_t;
    signal leido        : std_logic_vector(7 downto 0) := x"00";
    signal pos          : natural range 0 to 511 := 0;
    signal parte        : natural range 0 to 3 := 0;     -- cifra alta, cifra baja, espacio o salto
    signal activo       : std_logic := '0';
    signal enviar, listo : std_logic;
    signal car          : std_logic_vector(7 downto 0);
    signal cifra        : natural range 0 to 15;
    signal p_r          : std_logic_vector(31 downto 0) := (others => '0');
    signal f_r          : std_logic_vector(15 downto 0) := (others => '0');
begin
    primeros <= p_r;
    firma    <= f_r;

    process (clk)
    begin
        if rising_edge(clk) then
            if escribir = '1' then
                ram(to_integer(direccion)) <= byte;
                if direccion < 4 then p_r <= p_r(23 downto 0) & byte; end if;
                if direccion >= 510 then f_r <= f_r(7 downto 0) & byte; end if;
            end if;
            leido <= ram(pos);
        end if;
    end process;

    cifra <= to_integer(unsigned(leido(7 downto 4))) when parte = 0 else to_integer(unsigned(leido(3 downto 0)));
    car <= x"0D" when parte = 2 and pos mod 16 = 15 else
           x"20" when parte = 2 else
           x"0A" when parte = 3 else
           std_logic_vector(to_unsigned(48 + cifra, 8)) when cifra < 10 else
           std_logic_vector(to_unsigned(55 + cifra, 8));
    enviar <= activo;

    process (clk)
    begin
        if rising_edge(clk) then
            if empezar = '1' then
                activo <= '1';
                pos    <= 0;
                parte  <= 0;
            elsif activo = '1' and listo = '1' then
                if parte < 2 then
                    parte <= parte + 1;
                elsif parte = 2 and pos mod 16 = 15 then
                    parte <= 3;
                else
                    parte <= 0;
                    if pos = 511 then activo <= '0'; else pos <= pos + 1; end if;
                end if;
            end if;
        end if;
    end process;

    u_tx : entity work.transmisor
        generic map (CICLOS_BIT => CICLOS_BIT)
        port map (clk => clk, enviar => enviar, dato => car, listo => listo, tx => tx);
end architecture;
