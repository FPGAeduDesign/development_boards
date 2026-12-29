-- Banco de pruebas: hay una OLED en 0x3C y se lee lo que llega a la PC
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_escaner is
end entity;

architecture sim of tb_escaner is
    signal scl_ver, sda_ver : std_logic;          -- las líneas como '0' o '1', para las ondas
    signal clk          : std_logic := '0';
    signal scl, sda, tx : std_logic;
begin
    clk <= not clk after 5 ns;
    scl <= 'H';
    sda <= 'H';
    scl_ver <= to_x01(scl);
    sda_ver <= to_x01(sda);

    dut : entity work.escaner
        generic map (CUARTO => 4, CICLOS_BIT => 4, CICLOS_PAUSA => 1000)
        port map (clk => clk, scl => scl, sda => sda, tx => tx);

    oled : entity work.esclavo_i2c generic map (DIRECCION => 16#3C#) port map (scl => scl, sda => sda);

    lector : process
        variable b     : std_logic_vector(7 downto 0);
        variable texto : string(1 to 80);
        variable n     : natural := 0;
    begin
        wait until falling_edge(tx);
        wait for 60 ns;
        for i in 0 to 7 loop
            b(i) := tx;
            wait for 40 ns;
        end loop;
        if b = x"0A" then
            report texto(1 to n);
            n := 0;
        elsif b /= x"0D" then
            n := n + 1;
            texto(n) := character'val(to_integer(unsigned(b)));
        end if;
    end process;
end architecture;
