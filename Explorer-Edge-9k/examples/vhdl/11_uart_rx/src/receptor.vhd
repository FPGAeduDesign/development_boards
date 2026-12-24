-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 11 · Receptor serie: recibe un byte (8 datos, sin paridad, 1 parada)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity receptor is
    generic (CICLOS_BIT : positive);                 -- reloj / baudios
    port (
        clk   : in  std_logic;
        rx    : in  std_logic;
        dato  : out std_logic_vector(7 downto 0);
        nuevo : out std_logic                        -- '1' un ciclo cuando llega un byte
    );
end entity;

architecture rtl of receptor is
    signal sinc    : std_logic_vector(1 downto 0) := "11";        -- sincroniza la línea
    signal ocupado : std_logic := '0';
    signal cuenta  : natural range 0 to CICLOS_BIT - 1 := 0;
    signal bits    : natural range 0 to 9 := 0;                   -- 0: inicio, 9: parada
    signal byte    : std_logic_vector(7 downto 0) := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            sinc  <= sinc(0) & rx;
            nuevo <= '0';
            if ocupado = '0' then
                if sinc(1) = '0' then                -- empieza el bit de inicio
                    ocupado <= '1';
                    bits    <= 0;
                    cuenta  <= CICLOS_BIT / 2;       -- leer a la mitad de cada bit
                end if;
            elsif cuenta /= CICLOS_BIT - 1 then
                cuenta <= cuenta + 1;
            else
                cuenta <= 0;
                if bits = 0 and sinc(1) = '1' then   -- fue solo ruido
                    ocupado <= '0';
                elsif bits = 9 then
                    ocupado <= '0';
                    nuevo   <= sinc(1);              -- válido si la parada es '1'
                else
                    if bits /= 0 then
                        byte <= sinc(1) & byte(7 downto 1);
                    end if;
                    bits <= bits + 1;
                end if;
            end if;
        end if;
    end process;

    dato <= byte;
end architecture;
