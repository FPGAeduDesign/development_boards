-- Lee el bus I2C como lo haría la pantalla y muestra las líneas que recibe
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_hola_lcd is
end entity;

architecture sim of tb_hola_lcd is
    signal scl_ver, sda_ver : std_logic;          -- las líneas como '0' o '1', para las ondas
    signal clk      : std_logic := '0';
    signal scl, sda : std_logic;
begin
    clk <= not clk after 5 ns;
    scl <= 'H';
    sda <= 'H';
    scl_ver <= to_x01(scl);
    sda_ver <= to_x01(sda);

    dut : entity work.hola_lcd
        generic map (CUARTO => 2, CICLOS_ARRANQUE => 10, CICLOS_ORDEN => 10, CICLOS_SEGUNDO => 100000)
        port map (clk => clk, scl => scl, sda => sda);

    lector : process
        variable c, d     : std_logic;
        variable ca, da   : std_logic := '1';
        variable reg      : std_logic_vector(7 downto 0);
        variable bits     : natural := 0;
        variable numero   : natural := 0;               -- byte dentro de la transmisión
        variable mitad    : std_logic_vector(3 downto 0);
        variable alta     : boolean := true;
        variable pasos    : natural := 0;
        variable texto    : string(1 to 16);
        variable n        : natural := 0;
        variable v        : unsigned(7 downto 0);
    begin
        wait on scl, sda;
        c := to_x01(scl); d := to_x01(sda);
        if c = '1' and ca = '1' and da = '1' and d = '0' then
            bits := 0; numero := 0;
        elsif c = '1' and ca = '0' then
            if bits < 8 then reg := reg(6 downto 0) & d; end if;
            bits := bits + 1;
        elsif c = '0' and ca = '1' and bits = 9 then
            bits := 0;
            if numero = 0 then
                assert reg = x"4E" report "direccion inesperada" severity error;
            elsif reg(2) = '1' then                     -- E en alto: dato válido
                if pasos < 4 then
                    pasos := pasos + 1;                 -- las cuatro mitades sueltas
                elsif alta then
                    mitad := reg(7 downto 4); alta := false;
                else
                    alta := true;
                    v := unsigned(std_logic_vector'(mitad & reg(7 downto 4)));
                    if reg(0) = '1' then
                        n := n + 1;
                        texto(n) := character'val(to_integer(v));
                        if n = 16 then report "[" & texto & "]"; n := 0; end if;
                    end if;
                end if;
            end if;
            numero := numero + 1;
        end if;
        ca := c; da := d;
    end process;
end architecture;
