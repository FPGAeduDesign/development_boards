-- 24 · Modelo sencillo de las dos PSRAM internas, solo para simular (ráfagas y retardo al leer)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity modelo_psram is
    port (
        ck, cs_n : in    std_logic;
        dq       : inout std_logic_vector(15 downto 0)
    );
end entity;

architecture sim of modelo_psram is
begin
    process
        type mem_t is array (0 to 32767) of std_logic_vector(31 downto 0);
        variable mem  : mem_t := (others => (others => '0'));
        variable ca   : std_logic_vector(47 downto 0);
        variable flanco, dir, i : natural;
    begin
        dq <= (others => 'Z');
        wait until falling_edge(cs_n);
        flanco := 0;
        loop
            wait until ck'event or cs_n = '1';
            exit when cs_n = '1';
            flanco := flanco + 1;
            if flanco <= 6 then                                 -- la orden llega en 6 flancos
                ca := ca(39 downto 0) & dq(7 downto 0);
                if flanco = 6 then
                    dir := to_integer(unsigned(std_logic_vector'(ca(33 downto 22) & ca(21 downto 16) & ca(2 downto 0))));
                end if;
            elsif flanco >= 29 then                             -- datos tras la latencia
                i := (dir / 262144) * 8192 + (dir + (flanco - 29) / 2) mod 8192;   -- 3 cuadros de 16 líneas
                if ca(47) = '0' then
                    if flanco mod 2 = 1 then mem(i)(15 downto 0) := dq; else mem(i)(31 downto 16) := dq; end if;
                else
                    if flanco mod 2 = 1 then dq <= transport mem(i)(15 downto 0) after 12 ns; else dq <= transport mem(i)(31 downto 16) after 12 ns; end if;
                end if;
            end if;
        end loop;
    end process;
end architecture;
