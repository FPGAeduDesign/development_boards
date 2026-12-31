-- FPGAeduDesign · Kallpax Core-20k
-- 21 · Modelos de simulación: el divisor de reloj y la memoria
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CLKDIV is
    generic (DIV_MODE : string := "2");
    port (HCLKIN, RESETN, CALIB : in std_logic; CLKOUT : out std_logic);
end entity;

architecture modelo of CLKDIV is
    signal c : std_logic := '0';
begin
    c <= not c when rising_edge(HCLKIN);
    CLKOUT <= c;
end architecture;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity modelo_sdram is
    port (
        clk, cke, cs_n, ras_n, cas_n, wen_n : in std_logic;
        dqm  : in    std_logic_vector(3 downto 0);
        addr : in    std_logic_vector(10 downto 0);
        ba   : in    std_logic_vector(1 downto 0);
        dq   : inout std_logic_vector(31 downto 0) := (others => 'Z')
    );
end entity;

architecture modelo of modelo_sdram is
begin
    process (clk)
        -- Solo guarda las primeras filas de cada banco: basta para la prueba
        type memoria_t is array (0 to 4095) of std_logic_vector(31 downto 0);
        variable m : memoria_t;
        type filas_t is array (0 to 3) of integer;
        variable fila : filas_t := (others => -1);
        variable modo_puesto : boolean := false;
        variable orden : std_logic_vector(2 downto 0);
        variable b, p : natural;
        variable lectura : std_logic_vector(31 downto 0);
        variable falta : natural := 0;
    begin
        if rising_edge(clk) and cke = '1' and cs_n = '0' then
            if falta > 0 then                          -- latencia CAS 2
                falta := falta - 1;
                if falta = 0 then
                    dq <= lectura after 12 ns, (others => 'Z') after 23 ns;
                end if;
            end if;
            orden := ras_n & cas_n & wen_n;
            case orden is
                when "000" =>
                    assert addr(6 downto 4) = "010" report "latencia CAS distinta de 2" severity failure;
                    modo_puesto := true;
                when "011" =>
                    assert modo_puesto report "ACTIVAR antes de poner el modo" severity failure;
                    b := to_integer(unsigned(ba));
                    assert fila(b) = -1 report "el banco ya estaba abierto" severity failure;
                    fila(b) := to_integer(unsigned(addr));
                when "101" | "100" =>
                    b := to_integer(unsigned(ba));
                    assert fila(b) >= 0 report "leer o escribir sin fila abierta" severity failure;
                    p := (b * 1024 + (fila(b) mod 4) * 256 + to_integer(unsigned(addr(7 downto 0))));
                    if orden = "100" then
                        for i in 0 to 3 loop
                            if dqm(i) = '0' then
                                m(p)(8 * i + 7 downto 8 * i) := dq(8 * i + 7 downto 8 * i);
                            end if;
                        end loop;
                    else
                        lectura := m(p);
                        falta := 1;
                    end if;
                    if addr(10) = '1' then fila(b) := -1; end if;
                when "010" =>
                    fila := (others => -1);
                when others => null;
            end case;
        end if;
    end process;
end architecture;

library ieee;
use ieee.std_logic_1164.all;

entity ODDR is
    port (D0, D1, TX, CLK : in std_logic; Q0, Q1 : out std_logic);
end entity;

architecture modelo of ODDR is
begin
    Q0 <= D0 when CLK = '1' else D1;
    Q1 <= TX;
end architecture;
