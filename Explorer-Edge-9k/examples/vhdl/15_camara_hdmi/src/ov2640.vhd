-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 15 · Configura la cámara por SCCB (I2C) al encender
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.ov2640_tabla.all;

entity ov2640 is
    generic (CUARTO : positive; CICLOS_ARRANQUE : positive; CICLOS_PAUSA : positive);
    port (
        clk      : in    std_logic;
        scl, sda : inout std_logic
    );
end entity;

architecture rtl of ov2640 is
    type estados is (ESPERA, INICIO, DIRECCION, REGISTRO, VALOR, PARADA, FIN);
    signal estado       : estados := ESPERA;
    signal cuenta       : natural range 0 to CICLOS_ARRANQUE - 1 := 0;
    signal limite       : natural range 0 to CICLOS_ARRANQUE - 1;
    signal indice       : natural range 0 to TABLA'high := 0;
    signal primero      : std_logic := '1';
    signal pedir, listo : std_logic;
    signal op           : std_logic_vector(1 downto 0);
    signal dato         : std_logic_vector(7 downto 0);
    signal par          : std_logic_vector(15 downto 0);
begin
    par    <= TABLA(indice);
    limite <= CICLOS_ARRANQUE - 1 when primero = '1' else CICLOS_PAUSA - 1;
    pedir  <= '0' when estado = ESPERA or estado = FIN else '1';
    op     <= "00" when estado = INICIO else "11" when estado = PARADA else "01";
    dato   <= x"60" when estado = DIRECCION else           -- dirección de la OV2640
              par(15 downto 8) when estado = REGISTRO else par(7 downto 0);

    process (clk)
    begin
        if rising_edge(clk) then
            if estado = ESPERA then                        -- la cámara necesita tiempo entre órdenes
                if cuenta = limite then
                    cuenta <= 0;
                    estado <= INICIO;
                else
                    cuenta <= cuenta + 1;
                end if;
            elsif listo = '1' then
                case estado is
                    when INICIO    => estado <= DIRECCION;
                    when DIRECCION => estado <= REGISTRO;
                    when REGISTRO  => estado <= VALOR;
                    when VALOR     => estado <= PARADA;
                    when PARADA    =>
                        primero <= '0';
                        if indice = TABLA'high then
                            estado <= FIN;
                        else
                            indice <= indice + 1;
                            estado <= ESPERA;
                        end if;
                    when others => null;
                end case;
            end if;
        end if;
    end process;

    u_i2c : entity work.i2c
        generic map (CUARTO => CUARTO)
        port map (clk => clk, pedir => pedir, op => op, dato => dato, ack => '0',
                  listo => listo, leido => open, scl => scl, sda => sda);
end architecture;
