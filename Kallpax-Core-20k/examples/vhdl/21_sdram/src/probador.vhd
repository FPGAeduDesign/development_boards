-- FPGAeduDesign · Kallpax Core-20k
-- 21 · Probador: escribe los 8 MB, espera, los lee y cuenta las diferencias
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.placa.all;

entity probador is
    generic (
        PALABRAS : positive := 2 ** BITS_DIR;          -- menos en simulación
        PAUSA    : positive := CLK_HZ                  -- 1 s sin tocarla: prueba el refresco
    );
    port (
        clk      : in  std_logic;
        falla    : in  std_logic;                      -- pulso: estropea a propósito una escritura
        pide     : out std_logic;
        escribir : out std_logic;
        dir      : out unsigned(BITS_DIR - 1 downto 0);
        dato_e   : out std_logic_vector(31 downto 0);
        mascara  : out std_logic_vector(3 downto 0);
        hecho    : in  std_logic;
        dato_s   : in  std_logic_vector(31 downto 0);
        fase     : out unsigned(1 downto 0);           -- 0 escribiendo, 1 esperando, 2 leyendo
        pasadas  : out unsigned(15 downto 0);          -- en BCD
        errores  : out unsigned(23 downto 0)           -- en BCD
    );
end entity;

architecture rtl of probador is
    type estado_t is (BYTE_A, BYTE_B, BYTE_C, ESCRIBIR_TODO, DORMIR, LEER_TODO, COMPARAR);
    signal estado : estado_t := BYTE_A;
    signal a      : unsigned(BITS_DIR - 1 downto 0) := (others => '0');
    signal inv    : std_logic := '0';
    signal pendiente : std_logic := '0';
    signal reloj  : natural range 0 to PAUSA - 1 := 0;
    signal pas    : unsigned(15 downto 0) := (others => '0');
    signal err    : unsigned(23 downto 0) := (others => '0');
    signal leido, esperado : std_logic_vector(31 downto 0);
    signal de_bytes : std_logic := '0';                -- la lectura es la de la prueba de bytes

    function suma_bcd (v : unsigned) return unsigned is
        variable t : unsigned(v'length - 1 downto 0) := v;
    begin
        for i in 0 to v'length / 4 - 1 loop
            if t(4 * i + 3 downto 4 * i) = 9 then
                t(4 * i + 3 downto 4 * i) := x"0";
            else
                t(4 * i + 3 downto 4 * i) := t(4 * i + 3 downto 4 * i) + 1;
                exit;
            end if;
        end loop;
        return t;
    end function;

    -- Cada dirección guarda un valor distinto; en la pasada siguiente, el inverso
    function patron (d : unsigned; i : std_logic) return std_logic_vector is
        constant v : std_logic_vector(31 downto 0) := std_logic_vector(d(10 downto 0) & d(20 downto 0));
    begin
        if i = '1' then
            return not v;
        end if;
        return v;
    end function;
begin
    dir     <= a;
    pasadas <= pas;
    errores <= err;

    process (estado, a, inv, pendiente)
    begin
        pide     <= '1';
        escribir <= '0';
        mascara  <= "0000";
        dato_e   <= patron(a, inv);
        fase     <= "00";
        case estado is
            when BYTE_A =>                             -- todo a unos
                escribir <= '1';
                dato_e   <= x"FFFFFFFF";
            when BYTE_B =>                             -- ceros solo en los bytes 0 y 2
                escribir <= '1';
                dato_e   <= x"00000000";
                mascara  <= "1010";
            when BYTE_C =>
                null;
            when ESCRIBIR_TODO =>
                escribir <= '1';
                dato_e    <= patron(a, inv) xor (x"0000000" & "000" & pendiente);
            when DORMIR =>
                pide <= '0';
                fase <= "01";
            when LEER_TODO =>
                fase <= "10";
            when COMPARAR =>
                pide <= '0';
                fase <= "10";
        end case;
    end process;

    process (clk)
    begin
        if rising_edge(clk) then
            if falla = '1' then
                pendiente <= '1';
            end if;
            case estado is
                when BYTE_A =>
                    if hecho = '1' then estado <= BYTE_B; end if;
                when BYTE_B =>
                    if hecho = '1' then estado <= BYTE_C; end if;
                when BYTE_C =>
                    if hecho = '1' then
                        leido    <= dato_s;
                        esperado <= x"FF00FF00";
                        de_bytes <= '1';
                        estado   <= COMPARAR;
                    end if;
                when ESCRIBIR_TODO =>
                    if hecho = '1' then
                        pendiente <= '0';
                        if a = PALABRAS - 1 then
                            a      <= (others => '0');
                            estado <= DORMIR;
                        else
                            a <= a + 1;
                        end if;
                    end if;
                when DORMIR =>
                    if reloj = PAUSA - 1 then
                        reloj  <= 0;
                        estado <= LEER_TODO;
                    else
                        reloj <= reloj + 1;
                    end if;
                when LEER_TODO =>
                    if hecho = '1' then
                        leido    <= dato_s;
                        esperado <= patron(a, inv);
                        de_bytes <= '0';
                        estado   <= COMPARAR;
                    end if;
                when COMPARAR =>
                    if leido /= esperado and err /= x"999999" then
                        err <= suma_bcd(err);
                    end if;
                    if de_bytes = '1' then
                        estado <= ESCRIBIR_TODO;
                    elsif a = PALABRAS - 1 then
                        a      <= (others => '0');
                        inv    <= not inv;
                        pas    <= suma_bcd(pas);
                        estado <= BYTE_A;
                    else
                        a      <= a + 1;
                        estado <= LEER_TODO;
                    end if;
            end case;
        end if;
    end process;
end architecture;
