-- 22 · Modelo de un dispositivo I2C que solo confirma su dirección, para simular

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity esclavo_i2c is
    generic (DIRECCION : natural);
    port (scl, sda : inout std_logic);
end entity;

architecture sim of esclavo_i2c is
begin
    scl <= 'Z';

    process
        variable activo       : boolean := false;
        variable bits         : natural := 0;
        variable reg          : std_logic_vector(7 downto 0);
        variable scl_a, sda_a : std_logic := '1';
        variable c, d         : std_logic;
    begin
        sda <= 'Z';
        loop
            wait on scl, sda;
            c := to_x01(scl);
            d := to_x01(sda);
            if c = '1' and scl_a = '1' and sda_a = '1' and d = '0' then      -- inicio
                activo := true; bits := 0;
            elsif c = '1' and scl_a = '1' and sda_a = '0' and d = '1' then   -- parada
                activo := false; sda <= 'Z';
            elsif activo and c = '1' and scl_a = '0' then                    -- sube SCL
                if bits < 8 then reg := reg(6 downto 0) & d; end if;
                bits := bits + 1;
            elsif activo and c = '0' and scl_a = '1' then                    -- baja SCL
                if bits = 8 and to_integer(unsigned(reg(7 downto 1))) = DIRECCION then
                    sda <= '0';
                elsif bits = 9 then
                    activo := false; sda <= 'Z';
                end if;
            end if;
            scl_a := c;
            sda_a := d;
        end loop;
    end process;
end architecture;
