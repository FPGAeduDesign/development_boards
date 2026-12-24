-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 16 · Probador: escribe un patrón en toda la memoria y lo lee de vuelta
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity probador is
    generic (ULTIMA : natural);                          -- dirección de la última ráfaga
    port (
        clk       : in  std_logic;
        forzar    : in  std_logic;                       -- '1' inventa errores, para ver el aviso
        pedir     : out std_logic;
        escribir  : out std_logic;
        dir       : out unsigned(20 downto 0);
        dato_e    : out std_logic_vector(31 downto 0);
        siguiente : in  std_logic;
        dato_s    : in  std_logic_vector(31 downto 0);
        valido    : in  std_logic;
        listo     : in  std_logic;
        vueltas   : out unsigned(15 downto 0);           -- pasadas completas
        errores   : out unsigned(15 downto 0)            -- palabras mal leídas (se queda en FFFF)
    );
end entity;

architecture rtl of probador is
    type estados is (ESCRIBIR_P, ESCRIBIENDO, LEER_P, LEYENDO);
    signal estado        : estados := ESCRIBIR_P;
    signal base, w       : unsigned(20 downto 0) := (others => '0');
    signal n_vueltas     : unsigned(15 downto 0) := (others => '0');
    signal n_errores     : unsigned(15 downto 0) := (others => '0');

    -- Un dato distinto en cada dirección y en cada pasada
    function patron (d : unsigned(20 downto 0); v : unsigned(15 downto 0)) return std_logic_vector is
        variable a, b, c : std_logic_vector(10 downto 0);
    begin
        a := std_logic_vector(d(10 downto 0));
        b := std_logic_vector(d(20 downto 10));
        c := std_logic_vector(d(20 downto 11) xor d(9 downto 0)) & v(0);
        return a & c(9 downto 0) & b xor std_logic_vector(v) & std_logic_vector(v);
    end function;
begin
    pedir    <= '1' when estado = ESCRIBIR_P or estado = LEER_P else '0';
    escribir <= '1' when estado = ESCRIBIR_P else '0';
    dir      <= base;
    dato_e   <= patron(base, n_vueltas) when estado = ESCRIBIR_P else patron(w, n_vueltas);
    vueltas  <= n_vueltas;
    errores  <= n_errores;

    process (clk)
    begin
        if rising_edge(clk) then
            if estado = ESCRIBIR_P or estado = LEER_P then
                w <= base;
            end if;
            if siguiente = '1' then
                w <= w + 1;
            end if;
            if valido = '1' then
                if (dato_s /= patron(w, n_vueltas) or forzar = '1') and n_errores /= x"FFFF" then
                    n_errores <= n_errores + 1;
                end if;
                w <= w + 1;
            end if;

            case estado is
                when ESCRIBIR_P =>
                    if listo = '1' then estado <= ESCRIBIENDO; end if;
                when ESCRIBIENDO =>
                    if listo = '1' then
                        if base = ULTIMA then
                            base <= (others => '0');  estado <= LEER_P;
                        else
                            base <= base + 16;        estado <= ESCRIBIR_P;
                        end if;
                    end if;
                when LEER_P =>
                    if listo = '1' then estado <= LEYENDO; end if;
                when LEYENDO =>
                    if listo = '1' then
                        if base = ULTIMA then
                            base      <= (others => '0');
                            n_vueltas <= n_vueltas + 1;
                            estado    <= ESCRIBIR_P;
                        else
                            base <= base + 16;        estado <= LEER_P;
                        end if;
                    end if;
            end case;
        end if;
    end process;
end architecture;
