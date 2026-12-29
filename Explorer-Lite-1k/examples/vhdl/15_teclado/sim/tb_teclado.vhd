-- Simula el teclado: una tecla une su fila con su columna
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_teclado is
end entity;

architecture sim of tb_teclado is
    signal clk    : std_logic := '0';
    signal fila   : std_logic_vector(3 downto 0);
    signal col    : std_logic_vector(2 downto 0);
    signal col4   : std_logic;
    signal seg    : std_logic_vector(6 downto 0);
    signal dig    : std_logic_vector(3 downto 0);
    signal tx     : std_logic;
    signal col_ver  : std_logic_vector(2 downto 0);      -- 'L' (pull-down) se ve como '0'
    signal col4_ver : std_logic;
    signal pulsada : integer := -1;                      -- fila * 4 + columna
begin
    clk  <= not clk after 5 ns;
    col  <= (others => 'L');                             -- pull-down
    col4 <= 'L';

    col_ver  <= to_x01(col);
    col4_ver <= to_x01(col4);

    contacto : process (fila, pulsada)
    begin
        col  <= (others => 'Z');
        col4 <= 'Z';
        if pulsada >= 0 then
            if to_x01(fila(pulsada / 4)) = '1' then
                if pulsada mod 4 = 3 then col4 <= '1'; else col(pulsada mod 4) <= '1'; end if;
            end if;
        end if;
    end process;

    dut : entity work.teclado
        generic map (CICLOS_FASE => 6, CICLOS_VUELTA => 40, VUELTAS => 3, CICLOS_DIGITO => 50, CICLOS_BIT => 4)
        port map (clk => clk, fila => fila, col => col, col4 => col4, seg => seg, dig => dig, tx => tx);

    pulsar : process
        type lista_t is array (natural range <>) of integer;
        constant TECLAS : lista_t := (0, 5, 10, 15, 3, 13);       -- 1 5 9 D A 0
    begin
        for i in TECLAS'range loop
            pulsada <= TECLAS(i); wait for 4 us;
            pulsada <= -1;        wait for 4 us;
        end loop;
        report "Prueba terminada";
        wait;
    end process;

    lector : process
        variable b : std_logic_vector(7 downto 0);
    begin
        wait until falling_edge(tx);
        wait for 60 ns;
        for i in 0 to 7 loop b(i) := tx; wait for 40 ns; end loop;
        report "tecla " & character'val(to_integer(unsigned(b)));
    end process;
end architecture;
