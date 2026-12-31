-- FPGAeduDesign · Kallpax Core-20k
-- 22 · Banco de pruebas: lo que llega por UART debe ser lo que guarda el modelo
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_flash is
end entity;

architecture sim of tb_flash is
    signal clk : std_logic := '0';
    signal rx  : std_logic := '1';
    signal tx, cs_n, sclk, mosi, miso : std_logic;
    signal scl, sda : std_logic := 'H';
    signal led : std_logic_vector(7 downto 0);
    signal fin : boolean := false;
begin
    clk <= not clk after 5 ns when not fin else '0';
    scl <= 'H';
    sda <= 'H';
    dut : entity work.flash
        generic map (MEDIO => 8, ESPERA => 20, REBOTE => 4, CUARTO => 4, CICLOS_ARRANQUE => 100)
        port map (clk => clk, btn => '0', rx => rx, tx => tx, flash_cs_n => cs_n, flash_sclk => sclk,
                  flash_mosi => mosi, flash_miso => miso, oled_scl => scl, oled_sda => sda, led => led);
    mem : entity work.modelo_flash port map (cs_n => cs_n, sclk => sclk, mosi => mosi, miso => miso);

    process
        constant BIT_T : time := 8680 ns;
        constant ESPERADO : std_logic_vector(167 downto 0) := x"EF4017D1D2D3D4D5D6D7D8A0A1A2A3A4A5A6A70014";
        variable b : std_logic_vector(7 downto 0);
    begin
        wait for 500 us;
        assert led = x"EF" report "no leyó el fabricante" severity failure;
        rx <= '0'; wait for BIT_T;                     -- un byte cualquiera (00)
        for i in 0 to 7 loop wait for BIT_T; end loop;
        rx <= '1';
        for k in 0 to 20 loop
            wait until tx = '0' for 5 ms;
            assert tx = '0' report "falta un byte del informe" severity failure;
            wait for BIT_T * 1.5;
            for i in 0 to 7 loop b(i) := tx; wait for BIT_T; end loop;
            assert b = ESPERADO(167 - 8 * k downto 160 - 8 * k)
                report "byte " & integer'image(k) & " = " & to_hstring(b) severity failure;
        end loop;
        report "FLASH: correcto";
        fin <= true;
        wait;
    end process;
end architecture;
