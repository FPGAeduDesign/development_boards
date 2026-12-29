-- FPGAeduDesign · Explorer Lite-1k V1.0
-- 07 · Contador manual con dos pulsadores (tope estructural)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use work.placa.all;

entity pulsadores is
    generic (
        CICLOS_ESTABLE  : positive := CLK_HZ / 100;  -- 10 ms de antirrebote
        CICLOS_REFRESCO : positive := CLK_HZ / 1000  -- 1 ms por dígito
    );
    port (
        clk : in  std_logic;
        inc : in  std_logic;                         -- SW1: suma 1
        dec : in  std_logic;                         -- SW2: resta 1
        seg : out std_logic_vector(7 downto 0);
        dig : out std_logic_vector(3 downto 0)       -- (0) = DIG1, el de la izquierda
    );
end entity;

architecture estructural of pulsadores is
    type digitos is array (0 to 3) of natural range 0 to 9;  -- (0) = unidades
    signal valor            : digitos;
    signal hab              : std_logic_vector(0 to 4);
    signal inc_on, dec_on   : std_logic;
    signal inc_p, dec_p     : std_logic;
    signal borrar           : std_logic;
begin
    u_inc : entity work.antirrebote
        generic map (CICLOS_ESTABLE => CICLOS_ESTABLE)
        port map (clk => clk, boton => inc, estado => inc_on, pulso => inc_p);

    u_dec : entity work.antirrebote
        generic map (CICLOS_ESTABLE => CICLOS_ESTABLE)
        port map (clk => clk, boton => dec, estado => dec_on, pulso => dec_p);

    borrar <= inc_on and dec_on;                     -- los dos a la vez: 0000
    hab(0) <= inc_p or dec_p;

    cadena : for i in 0 to 3 generate
        u_digito : entity work.bcd
            port map (clk => clk, rst => borrar, hab => hab(i), baja => dec_p,
                      valor => valor(i), acarreo => hab(i + 1));
    end generate;

    u_display : entity work.display
        generic map (CICLOS_REFRESCO => CICLOS_REFRESCO)
        port map (clk => clk, um => valor(3), ce => valor(2), de => valor(1), un => valor(0),
                  seg => seg, dig => dig);
end architecture;
