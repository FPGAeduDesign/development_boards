-- 14 · Banco de pruebas: vectores del codificador TMDS y medidas del temporizador

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.all;

entity tb_hdmi_barras is
end entity;

architecture sim of tb_hdmi_barras is
  constant CLK_PERIOD : time := 10 ns;

  signal clk : std_logic := '0';
  signal rst : std_logic := '1';
  signal de  : std_logic := '0';
  signal d   : std_logic_vector(7 downto 0) := (others => '0');
  signal c   : std_logic_vector(1 downto 0) := "00";
  signal q   : std_logic_vector(9 downto 0);

  signal hsync, vsync, t_de : std_logic;
  signal tx : integer range 0 to 24;   -- H_TOTAL - 1
  signal ty : integer range 0 to 12;   -- V_TOTAL - 1
  signal de_d : std_logic := '0';      -- de retardado 1 ciclo para alinear con q

  function n1(v : std_logic_vector) return integer is
    variable n : integer := 0;
  begin
    for i in v'range loop
      if v(i) = '1' then n := n + 1; end if;
    end loop;
    return n;
  end function;

  type vec_t is record
    de_v : std_logic;
    d_v  : std_logic_vector(7 downto 0);
    c_v  : std_logic_vector(1 downto 0);
    q_v  : std_logic_vector(9 downto 0);
  end record;
  type vec_array is array (natural range <>) of vec_t;

  -- Vectores golden trazados con el modelo de referencia validado contra un
  -- decodificador TMDS de referencia (round-trip sobre 276k simbolos).
  -- Convencion: q(9) = inversion, q(8) = q_m(8); los tokens de control resetean
  -- la disparidad, asi que todo grupo de datos arranca con disparidad 0.
  constant VECS : vec_array := (
    ('0', x"00", "00", "1101010100"),   -- control c=00
    ('0', x"00", "01", "0010101011"),   -- control c=01
    ('0', x"00", "10", "0101010100"),   -- control c=10
    ('0', x"00", "11", "1010101011"),   -- control c=11
    ('1', x"00", "00", "0100000000"),   -- 0x00, disp 0       -> 0x100
    ('1', x"00", "00", "1111111111"),   -- 0x00, disp -8      -> 0x3FF
    ('0', x"00", "00", "1101010100"),
    ('1', x"FF", "00", "1000000000"),   -- 0xFF, disp 0       -> 0x200
    ('1', x"FF", "00", "0011111111"),   -- 0xFF, disp -8      -> 0x0FF
    ('0', x"00", "00", "1101010100"),
    ('1', x"01", "00", "0111111111"),   -- 0x01, disp 0       -> 0x1FF
    ('1', x"80", "00", "0110000000"),   -- 0x80, disp +8      -> 0x180
    ('1', x"3C", "00", "1001000001"),   -- 0x3C, disp +2      -> 0x241
    ('1', x"C3", "00", "1110111110"),   -- 0xC3, disp -2      -> 0x3BE
    ('1', x"FF", "00", "1000000000"),   -- 0xFF, disp +4      -> 0x200
    ('1', x"00", "00", "1111111111"),   -- 0x00, disp -4      -> 0x3FF
    ('0', x"00", "00", "1101010100"),
    ('1', x"5A", "00", "1001100011"),   -- 0x5A (ones_qm=4)   -> 0x263
    ('0', x"00", "00", "1101010100"),
    ('1', x"A9", "00", "0101100111")    -- 0xA9, disp 0       -> 0x167
  );
begin
  clk <= not clk after CLK_PERIOD / 2;

  dut_enc : entity work.tmds
    port map (clk => clk, rst => rst, de => de, d => d, c => c, q => q);

  dut_timing : entity work.video
    generic map (H_VIS => 16, H_FP => 2, H_SYNC => 4, H_BP => 3, V_VIS => 8, V_FP => 1, V_SYNC => 2, V_BP => 2)
    port map (clk => clk, rst => rst, hsync => hsync, vsync => vsync, de => t_de, x => tx, y => ty);

  -- Vigilante: evita simulaciones colgadas
  watchdog : process
  begin
    wait for 1 ms;
    assert false report "TIMEOUT: la simulacion no termino" severity failure;
    wait;
  end process;

  -- Balance DC en el cable: (unos - ceres) acumulado debe mantenerse acotado.
  -- de_d alinea de con q (q responde a las entradas del ciclo anterior).
  dc_check : process (clk)
    variable acc : integer := 0;
  begin
    if rising_edge(clk) then
      de_d <= de;
      if rst = '0' and de_d = '1' then
        acc := acc + 2 * n1(q) - 10;
        assert abs(acc) <= 12
          report "desbalance DC acumulado fuera de rango: " & integer'image(acc)
          severity failure;
      end if;
    end if;
  end process;

  stim : process
    variable cnt_de  : integer;
    variable cnt_hsy : integer;
    variable cnt_vsy : integer;
  begin
    -- Reset
    rst <= '1';
    wait for 5 * CLK_PERIOD;
    wait until rising_edge(clk);
    rst <= '0';
    wait until rising_edge(clk);

    -- 1) Vectores golden del codificador
    for i in VECS'range loop
      de <= VECS(i).de_v;
      d  <= VECS(i).d_v;
      c  <= VECS(i).c_v;
      wait until rising_edge(clk);
      wait for 1 ns;
      assert q = VECS(i).q_v
        report "vector " & integer'image(i) & ": q=" &
               integer'image(to_integer(unsigned(q))) & " se esperaba " &
               integer'image(to_integer(unsigned(VECS(i).q_v)))
        severity failure;
    end loop;

    -- 2) Timing: ancho de vsync, ancho de hsync y pixels visibles por linea
    de <= '0'; c <= "00"; d <= x"00";

    -- espera el primer ciclo de vsync='1' (muestreo sincrono) y mide el pulso
    loop
      wait until rising_edge(clk);
      exit when vsync = '1';
    end loop;
    cnt_vsy := 0;
    while vsync = '1' loop
      cnt_vsy := cnt_vsy + 1;
      wait until rising_edge(clk);
    end loop;
    -- V_SYNC=2 lineas x H_TOTAL=25 pixeles = 50 ciclos de reloj
    assert cnt_vsy = 50
      report "vsync duro " & integer'image(cnt_vsy) & " ciclos, se esperaban 50"
      severity failure;

    -- mide el ancho del siguiente pulso de hsync
    loop
      wait until rising_edge(clk);
      exit when hsync = '1';
    end loop;
    cnt_hsy := 0;
    while hsync = '1' loop
      cnt_hsy := cnt_hsy + 1;
      wait until rising_edge(clk);
    end loop;
    assert cnt_hsy = 4
      report "hsync duro " & integer'image(cnt_hsy) & " ciclos, se esperaban 4"
      severity failure;

    -- espera el primer pixel visible y cuenta los de esa linea (debe dar H_VIS)
    loop
      wait until rising_edge(clk);
      exit when t_de = '1';
    end loop;
    cnt_de := 0;
    while t_de = '1' loop
      cnt_de := cnt_de + 1;
      wait until rising_edge(clk);
    end loop;
    assert cnt_de = 16
      report "linea visible tuvo " & integer'image(cnt_de) & " pixels, se esperaban 16"
      severity failure;

    report "PASS: TMDS golden vectors OK (" & integer'image(VECS'length) &
           "), timing OK (vsync=2, hsync=4, visible=16)";
    report "Prueba terminada";
    finish;
  end process;
end architecture;
