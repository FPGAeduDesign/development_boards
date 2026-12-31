-- 25 · Modelo sencillo de un dispositivo I2C, solo para simular

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity esclavo_i2c is
    generic (RESPUESTA : std_logic_vector(15 downto 0) := x"FFFF");
    port (
        scl, sda  : inout std_logic;
        byte      : out   std_logic_vector(7 downto 0);  -- último byte recibido
        recibidos : out   natural                        -- bytes desde el último inicio
    );
end entity;

architecture sim of esclavo_i2c is
begin
    scl <= 'Z';

    process
        variable activo, leyendo : boolean := false;
        variable bits, n, envio  : natural := 0;
        variable reg             : std_logic_vector(7 downto 0);
        variable scl_a, sda_a    : std_logic := '1';
        variable c, d            : std_logic;
    begin
        sda <= 'Z';
        loop
            wait on scl, sda;
            c := to_x01(scl);
            d := to_x01(sda);
            if c = '1' and scl_a = '1' and sda_a = '1' and d = '0' then      -- inicio
                activo := true; leyendo := false; bits := 0; n := 0; envio := 0;
            elsif c = '1' and scl_a = '1' and sda_a = '0' and d = '1' then   -- parada
                activo := false; sda <= 'Z';
            elsif activo and c = '1' and scl_a = '0' then                    -- sube SCL
                if bits < 8 then reg := reg(6 downto 0) & d; end if;
                bits := bits + 1;
            elsif activo and c = '0' and scl_a = '1' then                    -- baja SCL
                if bits = 8 then
                    if not leyendo or n = 0 then
                        byte <= reg; n := n + 1; recibidos <= n;
                        sda <= '0';                                          -- confirma
                    else
                        sda <= 'Z';
                    end if;
                elsif bits = 9 then
                    bits := 0; sda <= 'Z';
                    if n = 1 and reg(0) = '1' then leyendo := true; end if;
                end if;
                if leyendo and bits < 8 and envio < 16 then
                    if RESPUESTA(15 - envio) = '0' then sda <= '0'; else sda <= 'Z'; end if;
                    envio := envio + 1;
                end if;
            end if;
            scl_a := c;
            sda_a := d;
        end loop;
    end process;
end architecture;
