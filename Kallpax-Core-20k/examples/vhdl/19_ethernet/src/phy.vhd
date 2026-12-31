-- FPGAeduDesign · Kallpax Core-20k
-- 19 · Busca el chip de red en las 32 direcciones y luego lee sus registros sin parar
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity phy is
    generic (MEDIO : positive; ARRANQUE : positive);
    port (
        clk   : in    std_logic;
        datos : out   red_t;
        mdc   : out   std_logic;
        mdio  : inout std_logic
    );
end entity;

architecture rtl of phy is
    type paso_t is (BUSCAR, ID1, ID2, ESTADO, ESPECIAL);
    signal paso    : paso_t := BUSCAR;
    signal dir     : unsigned(4 downto 0) := (others => '0');
    signal reg     : unsigned(4 downto 0);
    signal leido   : std_logic_vector(15 downto 0);
    signal empezar, listo, ocupado : std_logic := '0';
    signal espera  : natural range 0 to ARRANQUE - 1 := 0;
    signal r       : red_t := RED_VACIA;
begin
    with paso select reg <=
        "00010" when BUSCAR | ID1,
        "00011" when ID2,
        "00001" when ESTADO,
        "11111" when ESPECIAL;

    u_mdio : entity work.mdio
        generic map (MEDIO => MEDIO)
        port map (clk => clk, empezar => empezar, dir => dir, reg => reg, dato => leido,
                  listo => listo, mdc => mdc, mdio => mdio);

    datos <= r;

    process (clk)
    begin
        if rising_edge(clk) then
            empezar <= '0';
            if espera /= ARRANQUE - 1 then             -- el chip tarda en arrancar
                espera <= espera + 1;
            elsif ocupado = '0' then
                empezar <= '1';
                ocupado <= '1';
            elsif listo = '1' then
                ocupado <= '0';
                case paso is
                    when BUSCAR =>
                        if leido /= x"FFFF" and leido /= x"0000" then
                            r.hallado <= '1';
                            r.dir     <= "000" & std_logic_vector(dir);
                            paso      <= ID1;
                        else
                            r.hallado <= '0';
                            dir       <= dir + 1;
                        end if;
                    when ID1      => r.id1 <= leido; paso <= ID2;
                    when ID2      => r.id2 <= leido; paso <= ESTADO;
                    when ESTADO   => r.estado <= leido; paso <= ESPECIAL;
                    when ESPECIAL => r.especial <= leido; paso <= ID1;
                end case;
            end if;
        end if;
    end process;
end architecture;
