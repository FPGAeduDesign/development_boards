-- ============================================================
-- tb_led_blink.vhd
-- Testbench simple para led_blink
-- ============================================================
library ieee;
use ieee.std_logic_1164.all;

entity tb_led_blink is
end entity tb_led_blink;

architecture behavioral of tb_led_blink is

    component led_blink is
        generic (clk_freq : positive := 27E6);
        port (
            clk : in  std_logic;
            rst : in  std_logic;
            led : out std_logic_vector(3 downto 0)
        );
    end component;

    constant CLK_FREQ_SIM : positive := 20;
    constant CLK_PERIOD   : time     := 1 sec / CLK_FREQ_SIM;
    constant TOGGLE_TIME  : time     := CLK_PERIOD * (CLK_FREQ_SIM / 4);

    signal clk_tb : std_logic := '0';
    signal rst_tb : std_logic := '0';
    signal led_tb : std_logic_vector(3 downto 0);

begin

    clk_tb <= not clk_tb after CLK_PERIOD / 2;

    u_dut : led_blink
        generic map (clk_freq => CLK_FREQ_SIM)
        port map (
            clk => clk_tb,
            rst => rst_tb,
            led => led_tb
        );

    process
    begin
        -- Reset inicial
        rst_tb <= '1';
        wait for CLK_PERIOD;
        rst_tb <= '0';

        -- 4 toggles
        wait for TOGGLE_TIME * 4;

        -- Reset final
        rst_tb <= '1';
        wait for CLK_PERIOD;

        -- Termina la simulación
        assert false
            report "Simulacion terminada"
            severity failure;
    end process;

end architecture behavioral;