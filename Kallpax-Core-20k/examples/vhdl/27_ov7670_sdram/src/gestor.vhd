-- FPGAeduDesign · Kallpax Core-20k
-- 27 · Reparte la SDRAM entre la cámara y la pantalla, con tres cuadros
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- La cámara escribe en un cuadro, la pantalla muestra otro y el tercero es el último completo. Así
-- nunca se ve media imagen vieja y media nueva. Cada cuadro ocupa un banco de la memoria.
-- Una línea son 320 palabras: cinco bloques de 64.

entity gestor is
    port (
        clk          : in  std_logic;                      -- reloj de la memoria
        congelar     : in  std_logic;                      -- '1' deja quieta la imagen
        cam_cuadro   : in  std_logic;                      -- cambian de valor con cada suceso
        cam_aviso    : in  std_logic;
        cam_linea    : in  unsigned(8 downto 0);
        pan_aviso    : in  std_logic;
        pan_linea    : in  unsigned(8 downto 0);
        pide         : out std_logic;
        escribir     : out std_logic;
        bloque       : out unsigned(14 downto 0) := (others => '0');
        hecho        : in  std_logic;
        parte        : out unsigned(3 downto 0) := (others => '0')            -- línea par o impar, y bloque de 0 a 4
    );
end entity;

architecture rtl of gestor is
    signal s_cua, s_cam, s_pan   : std_logic_vector(2 downto 0) := "000";
    signal s_con                 : std_logic_vector(1 downto 0) := "00";
    signal escribe, muestra      : unsigned(1 downto 0) := "00";
    signal ultimo                : unsigned(1 downto 0) := "01";
    signal lin_c, lin_p          : unsigned(8 downto 0) := (others => '0');
    signal n_c, n_p              : unsigned(2 downto 0) := "101";    -- bloque que toca; 5 = nada pendiente
    signal ocupado, turno_cam    : std_logic := '0';

    -- El cuadro que no es ninguno de los otros dos
    function tercero(a, b : unsigned(1 downto 0)) return unsigned is
    begin
        for k in 0 to 2 loop
            if a /= k and b /= k then
                return to_unsigned(k, 2);
            end if;
        end loop;
        return "00";
    end function;
begin
    process (clk)
        variable m, u : unsigned(1 downto 0);
    begin
        if rising_edge(clk) then
            s_cua <= s_cua(1 downto 0) & cam_cuadro;       -- los avisos vienen de otros relojes
            s_cam <= s_cam(1 downto 0) & cam_aviso;
            s_pan <= s_pan(1 downto 0) & pan_aviso;
            s_con <= s_con(0) & congelar;
            m := muestra;
            u := ultimo;

            if s_pan(2) /= s_pan(1) then
                lin_p <= pan_linea;
                n_p   <= "000";
                if pan_linea = 0 then                      -- la pantalla cambia de cuadro al empezar
                    m := u;
                end if;
            end if;
            if s_cam(2) /= s_cam(1) then
                lin_c <= cam_linea;
                n_c   <= "000";
            end if;
            if s_cua(2) /= s_cua(1) and s_con(1) = '0' then
                u       := escribe;
                escribe <= tercero(u, m);
            end if;
            muestra <= m;
            ultimo  <= u;

            if ocupado = '1' then
                if hecho = '1' then
                    ocupado <= '0';
                    if turno_cam = '1' then
                        n_c <= n_c + 1;
                    else
                        n_p <= n_p + 1;
                    end if;
                end if;
            elsif n_p < 5 then                             -- la pantalla no puede esperar
                ocupado   <= '1';
                turno_cam <= '0';
                bloque    <= muestra & "0" & lin_p & n_p;
                parte     <= lin_p(0) & n_p;
            elsif n_c < 5 then
                ocupado   <= '1';
                turno_cam <= '1';
                bloque    <= escribe & "0" & lin_c & n_c;
                parte     <= lin_c(0) & n_c;
            end if;
        end if;
    end process;
    pide     <= ocupado;
    escribir <= turno_cam;
end architecture;
