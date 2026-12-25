-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 20 · Temporizador de video 1280x720 a 60 Hz, sincronizado con la cámara
-- Una línea de la cámara dura 1190 ciclos de 27 MHz. Aquí caben exactamente dos líneas
-- de 1666 píxeles a 75,6 MHz: así el ruido del HDMI cae igual en todas las filas y no forma franjas.
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;

entity video is
  generic (
    H_VIS : positive := 1280; H_FP : positive := 110; H_SYNC : positive := 40; H_BP : positive := 236;
    V_VIS : positive := 720; V_FP : positive := 5; V_SYNC : positive := 5;  V_BP : positive := 26
  );
  port (
    clk   : in  std_logic;
    rst   : in  std_logic;                        -- reset sincrono, activo en alto
    hsync : out std_logic;
    vsync : out std_logic;
    de    : out std_logic;                        -- 1 = pixel visible
    x     : out integer range 0 to H_VIS + H_FP + H_SYNC + H_BP - 1;  -- valido cuando de='1'
    y     : out integer range 0 to V_VIS + V_FP + V_SYNC + V_BP - 1
  );
end entity;

architecture rtl of video is
  constant H_TOTAL : positive := H_VIS + H_FP + H_SYNC + H_BP;
  constant V_TOTAL : positive := V_VIS + V_FP + V_SYNC + V_BP;
  signal hcnt : integer range 0 to H_TOTAL - 1 := 0;
  signal vcnt : integer range 0 to V_TOTAL - 1 := 0;
begin
  hsync <= '1' when hcnt >= H_VIS + H_FP and hcnt < H_VIS + H_FP + H_SYNC else '0';
  vsync <= '1' when vcnt >= V_VIS + V_FP and vcnt < V_VIS + V_FP + V_SYNC else '0';
  de    <= '1' when hcnt < H_VIS and vcnt < V_VIS else '0';
  x <= hcnt;
  y <= vcnt;

  process (clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        hcnt <= 0;
        vcnt <= 0;
      elsif hcnt = H_TOTAL - 1 then
        hcnt <= 0;
        if vcnt = V_TOTAL - 1 then
          vcnt <= 0;
        else
          vcnt <= vcnt + 1;
        end if;
      else
        hcnt <= hcnt + 1;
      end if;
    end if;
  end process;
end architecture;
