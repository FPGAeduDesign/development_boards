-- FPGAeduDesign · Kallpax Core-20k
-- 21 · Banco de pruebas: dos pasadas sin errores y uno provocado
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_sdram_prueba is
end entity;

architecture sim of tb_sdram_prueba is
    signal clk : std_logic := '0';
    signal rx  : std_logic := '1';
    signal tx  : std_logic;
    signal scl, sda : std_logic := 'H';
    signal led : std_logic_vector(7 downto 0);
    signal sclk, cke, cs_n, ras_n, cas_n, wen_n : std_logic;
    signal dqm : std_logic_vector(3 downto 0);
    signal addr : std_logic_vector(10 downto 0);
    signal ba : std_logic_vector(1 downto 0);
    signal dq : std_logic_vector(31 downto 0);
    signal fin : boolean := false;
begin
    clk <= not clk after 5 ns when not fin else '0';
    scl <= 'H';
    sda <= 'H';

    dut : entity work.sdram_prueba
        generic map (PALABRAS => 1024, PAUSA => 1000, ARRANQUE => 100, CUARTO => 4, CICLOS_ARRANQUE => 100)
        port map (clk => clk, rx => rx, tx => tx, oled_scl => scl, oled_sda => sda, led => led,
                  O_sdram_clk => sclk, O_sdram_cke => cke, O_sdram_cs_n => cs_n, O_sdram_ras_n => ras_n,
                  O_sdram_cas_n => cas_n, O_sdram_wen_n => wen_n, O_sdram_dqm => dqm, O_sdram_addr => addr,
                  O_sdram_ba => ba, IO_sdram_dq => dq);

    mem : entity work.modelo_sdram
        port map (clk => sclk, cke => cke, cs_n => cs_n, ras_n => ras_n, cas_n => cas_n, wen_n => wen_n,
                  dqm => dqm, addr => addr, ba => ba, dq => dq);

    process
        procedure envia (b : std_logic_vector(7 downto 0)) is
            constant BIT_T : time := 8680 ns;
        begin
            rx <= '0'; wait for BIT_T;
            for i in 0 to 7 loop rx <= b(i); wait for BIT_T; end loop;
            rx <= '1'; wait for BIT_T;
        end procedure;
    begin
        wait until unsigned(led(6 downto 0)) = 2 for 20 ms;
        assert unsigned(led(6 downto 0)) = 2 report "no completó dos pasadas" severity failure;
        assert led(7) = '0' report "hubo errores con la memoria sana" severity failure;
        envia(x"65");
        wait until led(7) = '1' for 20 ms;
        assert led(7) = '1' report "no detectó el error provocado" severity failure;
        report "SDRAM: correcto";
        fin <= true;
        wait;
    end process;
end architecture;
