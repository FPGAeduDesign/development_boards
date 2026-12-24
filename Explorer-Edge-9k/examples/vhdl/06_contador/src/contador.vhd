-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 06 · Contador 0000-9999 en el display (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity contador is
    generic (
        CICLOS_CUENTA   : positive := CLK_HZ / 33;   -- 33 cuentas por segundo
        CICLOS_REFRESCO : positive := CLK_HZ / 1000  -- 1 ms por dígito
    );
    port (
        clk : in  std_logic;
        rst : in  std_logic;                         -- SW1
        dir : in  std_logic;                         -- DIP 4: '0' sube, '1' baja
        seg : out std_logic_vector(7 downto 0);
        dig : out std_logic_vector(3 downto 0)       -- (0) = DIG1, el de la izquierda
    );
end entity;

architecture estructural of contador is
    type digitos is array (0 to 3) of natural range 0 to 9;  -- (0) = unidades
    signal dir_s    : std_logic_vector(1 downto 0) := "00";  -- sincroniza el interruptor
    signal valor    : digitos;
    signal hab      : std_logic_vector(0 to 4);
begin
    process (clk)
    begin
        if rising_edge(clk) then
            dir_s <= dir_s(0) & dir;
        end if;
    end process;

    u_cuenta : entity work.divisor
        generic map (CICLOS => CICLOS_CUENTA)
        port map (clk => clk, pulso => hab(0));

    cadena : for i in 0 to 3 generate
        u_digito : entity work.bcd
            port map (clk => clk, rst => rst, hab => hab(i), baja => dir_s(1),
                      valor => valor(i), acarreo => hab(i + 1));
    end generate;

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, um => valor(3), ce => valor(2), de => valor(1), un => valor(0),
                  seg => seg, dig => dig);
end architecture;
