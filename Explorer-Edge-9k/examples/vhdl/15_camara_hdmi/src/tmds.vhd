-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 15 · Codificador TMDS 8b/10b en dos etapas (DVI 1.0, como en Project F)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tmds is
  port (
    clk : in  std_logic;
    rst : in  std_logic;                      -- reset sincrono, activo en alto
    de  : in  std_logic;                      -- 1: dato de video, 0: periodo de control
    d   : in  std_logic_vector(7 downto 0);
    c   : in  std_logic_vector(1 downto 0);   -- control (solo con de='0')
    q   : out std_logic_vector(9 downto 0)
  );
end entity;

architecture rtl of tmds is
  -- tokens de control del periodo de blanking (DVI 1.0)
  type ctl_table_t is array (0 to 3) of std_logic_vector(9 downto 0);
  constant CTL : ctl_table_t := (
    0 => "1101010100",   -- C1=0 C0=0
    1 => "0010101011",   -- C1=0 C0=1
    2 => "0101010100",   -- C1=1 C0=0
    3 => "1010101011");  -- C1=1 C0=1

  signal disparity : integer range -8 to 8 := 0;

  signal qm_r  : std_logic_vector(8 downto 0) := (others => '0');   -- entre las dos etapas
  signal de_r  : std_logic := '0';
  signal c_r   : std_logic_vector(1 downto 0) := "00";
  signal uno_r : natural range 0 to 8 := 0;

  function n1(v : std_logic_vector) return natural is
    variable n : natural := 0;
  begin
    for i in v'range loop
      if v(i) = '1' then n := n + 1; end if;
    end loop;
    return n;
  end function;
begin
  -- etapa 1: 8b -> 9b (q_m), minimizando transiciones
  process (clk)
    variable ones_d : natural;
    variable q_m    : std_logic_vector(8 downto 0);
  begin
    if rising_edge(clk) then
      ones_d := n1(d);
      q_m(0) := d(0);
      if ones_d > 4 or (ones_d = 4 and d(0) = '0') then
        for i in 1 to 7 loop
          q_m(i) := q_m(i - 1) xnor d(i);
        end loop;
        q_m(8) := '0';
      else
        for i in 1 to 7 loop
          q_m(i) := q_m(i - 1) xor d(i);
        end loop;
        q_m(8) := '1';
      end if;
      qm_r  <= q_m;
      uno_r <= n1(q_m(7 downto 0));
      de_r  <= de;
      c_r   <= c;
    end if;
  end process;

  process (clk)
    variable q_m     : std_logic_vector(8 downto 0);
    variable ones_qm : natural;
    variable qm8     : integer range 0 to 1;
  begin
    if rising_edge(clk) then
      q_m := qm_r;
      if rst = '1' then
        disparity <= 0;
        q <= CTL(0);
      elsif de_r = '0' then
        q <= CTL(to_integer(unsigned(c_r)));
        disparity <= 0;   -- la especificacion resetea la disparidad tras cada token de control
      else
        -- etapa 2: 9b -> 10b, manteniendo el balance DC
        -- q(9) = flag de inversion; q(8) = q_m(8)
        if q_m(8) = '1' then qm8 := 1; else qm8 := 0; end if;
        ones_qm := uno_r;
        if disparity = 0 or ones_qm = 4 then
          if q_m(8) = '1' then
            q <= '0' & '1' & q_m(7 downto 0);      -- XOR, directo
            disparity <= disparity + ones_qm - (8 - ones_qm);
          else
            q <= '1' & '0' & not q_m(7 downto 0);  -- XNOR, invertido
            disparity <= disparity + (8 - ones_qm) - ones_qm;
          end if;
        else
          if (disparity > 0 and ones_qm > 4) or
             (disparity < 0 and ones_qm < 4) then
            q <= '1' & q_m(8) & not q_m(7 downto 0);  -- invertido
            disparity <= disparity + 2 * qm8 + (8 - ones_qm) - ones_qm;
          else
            q <= '0' & q_m(8) & q_m(7 downto 0);      -- directo
            disparity <= disparity + ones_qm - (8 - ones_qm) + 2 * (qm8 - 1);
          end if;
        end if;
      end if;
    end if;
  end process;
end architecture;
