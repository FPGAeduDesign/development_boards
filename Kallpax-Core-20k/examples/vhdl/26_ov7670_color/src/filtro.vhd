-- FPGAeduDesign · Kallpax Core-20k
-- 26 · Filtro de líneas: quita el brillo de más o de menos que trae cada fila completa
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- El ruido de la alimentación desplaza filas enteras. Cada fila se compara, punto por punto, con la
-- anterior ya corregida: la mediana de esas diferencias es el desplazamiento, y se resta a la fila.
-- La mediana sale de un histograma: se recorre hasta reunir la mitad de los 320 puntos.

entity filtro is
    port (
        clk       : in  std_logic;
        activar   : in  std_logic;                         -- '1' filtra, '0' deja pasar la imagen
        entra_ok  : in  std_logic;
        dir_entra : in  unsigned(16 downto 0);
        columna   : in  unsigned(8 downto 0);
        entra     : in  std_logic_vector(7 downto 0);
        escribir  : out std_logic;
        dir_sale  : out unsigned(16 downto 0);
        sale      : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of filtro is
    type fila_t  is array (0 to 511) of unsigned(7 downto 0);
    type histo_t is array (0 to 511) of unsigned(8 downto 0);
    type estado_t is (RECIBE, BUSCA, CORRIGE);
    signal actual, anterior : fila_t  := (others => (others => '0'));
    attribute ram_style : string;
    attribute ram_style of actual, anterior : signal is "distributed";   -- en LUT: la BSRAM es para la imagen
    signal histo            : histo_t := (others => (others => '0'));
    signal estado           : estado_t := RECIBE;
    signal paso             : std_logic_vector(4 downto 0) := "00000";
    signal activo           : std_logic_vector(1 downto 0) := "00";
    signal col              : unsigned(8 downto 0) := (others => '0');
    signal base             : unsigned(16 downto 0) := (others => '0');
    signal punto            : unsigned(7 downto 0) := (others => '0');
    signal act_l, ant_l     : unsigned(7 downto 0) := (others => '0');
    signal dif, dir_h       : unsigned(8 downto 0) := (others => '0');  -- diferencia + 256
    signal dir_he           : unsigned(8 downto 0);
    signal his_l, his_e     : unsigned(8 downto 0) := (others => '0');
    signal his_ok           : std_logic;
    signal i                : unsigned(9 downto 0) := (others => '0');
    signal i1               : unsigned(8 downto 0) := (others => '0');
    signal val              : std_logic := '0';
    signal suma             : unsigned(9 downto 0) := (others => '0');
    signal hallada          : std_logic := '0';
    signal corr             : signed(9 downto 0) := (others => '0');
    signal c1, c2           : unsigned(8 downto 0) := (others => '0');
    signal v1, v2           : std_logic := '0';
    signal res              : unsigned(7 downto 0) := (others => '0');
begin
    -- Memorias de una fila: la que llega y la anterior ya corregida
    process (clk)
    begin
        if rising_edge(clk) then
            if entra_ok = '1' then
                actual(to_integer(columna)) <= unsigned(entra);
            end if;
            act_l <= actual(to_integer(i(8 downto 0)));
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
    dir_h  <= i(8 downto 0) when estado = BUSCA else dif;
    dir_he <= i1 when estado = BUSCA else dif;             -- una sola dirección de escritura: así cabe en BSRAM
    his_ok <= val when estado = BUSCA else paso(4);
    his_e  <= (others => '0') when estado = BUSCA else his_l + 1;
    process (clk)
    begin
        if rising_edge(clk) then
            if his_ok = '1' then
                histo(to_integer(dir_he)) <= his_e;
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
            i1     <= i(8 downto 0);
            c1     <= i(8 downto 0);
            c2     <= c1;

            case estado is
                when RECIBE =>                             -- entre dos puntos hay 16 ciclos
                    if entra_ok = '1' then
                        col     <= columna;
                        punto   <= unsigned(entra);
                        base    <= dir_entra - columna;
                        paso(0) <= '1';
                    end if;
                    if paso(1) = '1' then
                        dif <= ('0' & punto) - ('0' & ant_l) + 256;
                    end if;
                    if paso(4) = '1' and col = 319 then
                        estado  <= BUSCA;
                        i       <= (others => '0');
                        suma    <= (others => '0');
                        hallada <= '0';
                    end if;

                when BUSCA =>                              -- la mediana es donde se juntan 160 puntos
                    if i < 512 then
                        i   <= i + 1;
                        val <= '1';
                    elsif val = '0' then
                        estado <= CORRIGE;
                        i      <= (others => '0');
                        if activo(1) = '0' or base = 0 then
                            corr <= (others => '0');       -- la primera fila no tiene con qué compararse
                        end if;
                    end if;
                    if val = '1' then
                        suma <= suma + his_l;
                        if hallada = '0' and suma + his_l >= 160 then
                            hallada <= '1';
                            d       := signed(resize(i1, 10)) - 256;
                            corr    <= d - shift_right(d, 3);   -- 7/8: sigue los cambios reales de luz
                        end if;
                    end if;

                when CORRIGE =>
                    if i < 320 then
                        i  <= i + 1;
                        v1 <= '1';
                    elsif v1 = '0' and v2 = '0' then
                        estado <= RECIBE;
                    end if;
            end case;

            r := signed(resize(act_l, 10)) - corr;
            if r < 0 then
                res <= (others => '0');
            elsif r > 255 then
                res <= (others => '1');
            else
                res <= unsigned(r(7 downto 0));
            end if;
        end if;
    end process;

    escribir <= v2;
    dir_sale <= base + c2;
    sale     <= std_logic_vector(res);
end architecture;
