-- FPGAeduDesign · Kallpax Core-20k
-- 27 · Filtro de líneas: quita el brillo de más o de menos que trae cada fila completa
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- El ruido de la alimentación desplaza filas enteras. Cada fila se compara, punto por punto, con la
-- anterior ya corregida: la mediana de esas diferencias es el desplazamiento, y se resta a la fila.
-- La mediana sale de un histograma: se recorre hasta reunir la mitad de los 640 puntos.
-- La fila sale completa, un píxel por ciclo, antes de que la cámara empiece a enviar la siguiente.

entity filtro is
    port (
        clk     : in  std_logic;
        activar : in  std_logic;                           -- '1' filtra, '0' deja pasar la imagen
        entra   : in  std_logic;
        col_e   : in  unsigned(9 downto 0);
        fila_e  : in  unsigned(8 downto 0);
        y_e     : in  std_logic_vector(7 downto 0);
        c_e     : in  std_logic_vector(7 downto 0);
        sale    : out std_logic;
        col_s   : out unsigned(9 downto 0);
        fila_s  : out unsigned(8 downto 0);
        y_s     : out std_logic_vector(7 downto 0);
        c_s     : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of filtro is
    type actual_t   is array (0 to 1023) of std_logic_vector(15 downto 0);
    type anterior_t is array (0 to 1023) of unsigned(7 downto 0);
    type histo_t    is array (0 to 511) of unsigned(9 downto 0);
    type estado_t   is (RECIBE, BUSCA, CORRIGE);
    signal actual       : actual_t   := (others => (others => '0'));     -- fila que llega: brillo y color
    signal anterior     : anterior_t := (others => (others => '0'));     -- fila de arriba ya corregida
    signal histo        : histo_t    := (others => (others => '0'));
    signal estado       : estado_t := RECIBE;
    signal paso         : std_logic_vector(4 downto 0) := "00000";
    signal activo       : std_logic_vector(1 downto 0) := "00";
    signal col, c1, c2  : unsigned(9 downto 0) := (others => '0');
    signal fila         : unsigned(8 downto 0) := (others => '0');
    signal punto, ant_l : unsigned(7 downto 0) := (others => '0');
    signal act_l        : std_logic_vector(15 downto 0) := (others => '0');
    signal dif, i1      : unsigned(7 downto 0) := (others => '0');       -- diferencia + 128, de 0 a 255
    signal dir_h, dir_g : unsigned(7 downto 0);
    signal his_l, his_e : unsigned(9 downto 0) := (others => '0');
    signal his_ok       : std_logic;
    signal i            : unsigned(9 downto 0) := (others => '0');
    signal val, hallada : std_logic := '0';
    signal suma         : unsigned(10 downto 0) := (others => '0');
    signal corr         : signed(9 downto 0) := (others => '0');
    signal v1, v2       : std_logic := '0';
    signal res          : unsigned(7 downto 0) := (others => '0');
    signal tono         : std_logic_vector(7 downto 0) := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if entra = '1' then
                actual(to_integer(col_e)) <= y_e & c_e;
            end if;
            act_l <= actual(to_integer(i));
        end if;
    end process;

    process (clk)
    begin
        if rising_edge(clk) then
            if v2 = '1' then
                anterior(to_integer(c2)) <= res;
            end if;
            ant_l <= anterior(to_integer(col));
        end if;
    end process;

    -- Histograma: suma 1 por cada punto y se borra al recorrerlo
    dir_h  <= i(7 downto 0) when estado = BUSCA else dif;
    dir_g  <= i1 when estado = BUSCA else dif;             -- una sola dirección de escritura: así cabe en BSRAM
    his_ok <= val when estado = BUSCA else paso(4);
    his_e  <= (others => '0') when estado = BUSCA else his_l + 1;
    process (clk)
    begin
        if rising_edge(clk) then
            if his_ok = '1' then
                histo(to_integer(dir_g)) <= his_e;
            end if;
            his_l <= histo(to_integer(dir_h));
        end if;
    end process;

    process (clk)
        variable d, r : signed(9 downto 0);
    begin
        if rising_edge(clk) then
            activo <= activo(0) & activar;
            paso   <= paso(3 downto 0) & '0';
            val    <= '0';
            v1     <= '0';
            v2     <= v1;
            i1     <= i(7 downto 0);
            c1     <= i;
            c2     <= c1;

            case estado is
                when RECIBE =>                             -- entre dos píxeles hay 8 ciclos
                    if entra = '1' then
                        col     <= col_e;
                        fila    <= fila_e;
                        punto   <= unsigned(y_e);
                        paso(0) <= '1';
                    end if;
                    if paso(1) = '1' then
                        d := signed(resize(punto, 10)) - signed(resize(ant_l, 10)) + 128;
                        if d < 0 then
                            dif <= (others => '0');
                        elsif d > 255 then
                            dif <= (others => '1');
                        else
                            dif <= unsigned(d(7 downto 0));
                        end if;
                    end if;
                    if paso(4) = '1' and col = 639 then
                        estado  <= BUSCA;
                        i       <= (others => '0');
                        suma    <= (others => '0');
                        hallada <= '0';
                    end if;

                when BUSCA =>                              -- la mediana es donde se juntan 320 puntos
                    if i < 256 then
                        i   <= i + 1;
                        val <= '1';
                    elsif val = '0' then
                        estado <= CORRIGE;
                        i      <= (others => '0');
                        if activo(1) = '0' or fila = 0 then
                            corr <= (others => '0');       -- la primera fila no tiene con qué compararse
                        end if;
                    end if;
                    if val = '1' then
                        suma <= suma + his_l;
                        if hallada = '0' and suma + his_l >= 320 then
                            hallada <= '1';
                            d       := signed(resize(i1, 10)) - 128;
                            corr    <= d - shift_right(d, 3);   -- 7/8: sigue los cambios reales de luz
                        end if;
                    end if;

                when CORRIGE =>
                    if i < 640 then
                        i  <= i + 1;
                        v1 <= '1';
                    elsif v1 = '0' and v2 = '0' then
                        estado <= RECIBE;
                    end if;
            end case;

            tono <= act_l(7 downto 0);
            r    := signed(resize(unsigned(act_l(15 downto 8)), 10)) - corr;
            if r < 0 then
                res <= (others => '0');
            elsif r > 255 then
                res <= (others => '1');
            else
                res <= unsigned(r(7 downto 0));
            end if;
        end if;
    end process;

    sale   <= v2;
    col_s  <= c2;
    fila_s <= fila;
    y_s    <= std_logic_vector(res);
    c_s    <= tono;
end architecture;
