-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 20 · Codificador TMDS 8b/10b en seis etapas cortas, para 74,25 MHz (DVI 1.0)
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

  -- cada etapa hace una sola cosa: así la ruta entre registros es corta
  signal d_0, d_1                : std_logic_vector(7 downto 0) := (others => '0');
  signal bajo_0, alto_0          : unsigned(2 downto 0) := "000";   -- unos en cada mitad de d
  signal de_0                    : std_logic := '0';
  signal c_0                     : std_logic_vector(1 downto 0) := "00";
  signal xnor_1                  : boolean := false;
  signal qm_2, qm_3, qm_4        : std_logic_vector(8 downto 0) := (others => '0');
  signal bajo_3, alto_3          : unsigned(2 downto 0) := "000";   -- unos en cada mitad de q_m
  signal mas_4, menos_4          : signed(4 downto 0) := "00000";   -- unos - ceros, y lo contrario
  signal inv_4, dir_4            : signed(4 downto 0) := "00000";   -- ajuste al invertir o no
  signal cero_4                  : boolean := true;
  signal de_1, de_2, de_3, de_4  : std_logic := '0';
  signal c_1, c_2, c_3, c_4      : std_logic_vector(1 downto 0) := "00";
  signal disparity               : signed(4 downto 0) := "00000";

  function n1(v : std_logic_vector) return natural is
    variable n : natural := 0;
  begin
    for i in v'range loop
      if v(i) = '1' then n := n + 1; end if;
    end loop;
    return n;
  end function;
begin
  process (clk)
    variable q_m : std_logic_vector(8 downto 0);
    variable dif : signed(4 downto 0);
    variable unos : unsigned(3 downto 0);
  begin
    if rising_edge(clk) then
      -- 1: cuenta los unos del dato por mitades
      d_0    <= d;
      bajo_0 <= to_unsigned(n1(d(3 downto 0)), 3);
      alto_0 <= to_unsigned(n1(d(7 downto 4)), 3);
      de_0 <= de;    c_0 <= c;

      -- 2: ¿conviene XNOR para tener menos transiciones?
      unos := ("0" & bajo_0) + ("0" & alto_0);
      d_1    <= d_0;
      xnor_1 <= unos > 4 or (unos = 4 and d_0(0) = '0');
      de_1 <= de_0;  c_1 <= c_0;

      -- 3: 8 bits -> 9 bits (q_m)
      q_m(0) := d_1(0);
      for i in 1 to 7 loop
        if xnor_1 then q_m(i) := q_m(i - 1) xnor d_1(i);
        else           q_m(i) := q_m(i - 1) xor d_1(i);
        end if;
      end loop;
      if xnor_1 then q_m(8) := '0'; else q_m(8) := '1'; end if;
      qm_2 <= q_m;
      de_2 <= de_1;  c_2 <= c_1;

      -- 4: cuenta los unos de q_m por mitades
      bajo_3 <= to_unsigned(n1(qm_2(3 downto 0)), 3);
      alto_3 <= to_unsigned(n1(qm_2(7 downto 4)), 3);
      qm_3 <= qm_2;
      de_3 <= de_2;  c_3 <= c_2;

      -- 5: deja calculados los cuatro ajustes posibles
      dif := signed(shift_left(("00" & bajo_3) + ("00" & alto_3), 1)) - 8;
      mas_4   <= dif;
      menos_4 <= -dif;
      if qm_3(8) = '1' then
        inv_4 <= 2 - dif;  dir_4 <= dif;
      else
        inv_4 <= -dif;     dir_4 <= dif - 2;
      end if;
      cero_4 <= dif = 0;
      qm_4 <= qm_3;
      de_4 <= de_3;  c_4 <= c_3;
    end if;
  end process;

  -- 6: 9 bits -> 10 bits, manteniendo el balance DC
  process (clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        disparity <= "00000";
        q <= CTL(0);
      elsif de_4 = '0' then
        q <= CTL(to_integer(unsigned(c_4)));
        disparity <= "00000";   -- la especificacion resetea la disparidad tras cada token de control
      elsif disparity = 0 or cero_4 then
        if qm_4(8) = '1' then
          q <= "01" & qm_4(7 downto 0);
          disparity <= disparity + mas_4;
        else
          q <= "10" & not qm_4(7 downto 0);
          disparity <= disparity + menos_4;
        end if;
      elsif disparity(4) = mas_4(4) then       -- mismo signo: invertir
        q <= '1' & qm_4(8) & not qm_4(7 downto 0);
        disparity <= disparity + inv_4;
      else
        q <= '0' & qm_4(8) & qm_4(7 downto 0);
        disparity <= disparity + dir_4;
      end if;
    end if;
  end process;
end architecture;
