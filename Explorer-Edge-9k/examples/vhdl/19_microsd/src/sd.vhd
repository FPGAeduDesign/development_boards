-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 19 · Tarjeta microSD en modo SPI: la inicia y lee el sector 0 (solo lectura)
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sd is
    generic (LENTO : positive; RAPIDO : positive; CICLOS_PAUSA : positive);
    port (
        clk       : in  std_logic;
        repetir   : in  std_logic;                       -- pulso: volver a leer la tarjeta
        tipo      : out std_logic_vector(1 downto 0);    -- 1: SD v1, 2: SD v2, 3: SDHC/SDXC
        fallo     : out std_logic_vector(7 downto 0);    -- paso y respuesta del último error
        correcto  : out std_logic;                       -- '1': el sector 0 está en la memoria
        escribir  : out std_logic;                       -- guarda un byte del sector
        direccion : out unsigned(8 downto 0);
        byte      : out std_logic_vector(7 downto 0);
        cs_n, sck, mosi : out std_logic;
        miso      : in  std_logic
    );
end entity;

architecture rtl of sd is
    type estados is (PAUSA, PULSOS, ORDEN, RESPUESTA, EXTRA, TESTIGO, DATOS, CRC, SOLTAR, FIN);
    -- órdenes, en el orden en que se usan
    type paso_t is (CMD0, CMD8, CMD55, ACMD41, CMD58, CMD17);

    signal estado       : estados := PAUSA;
    signal paso         : paso_t := CMD0;
    signal espera       : natural range 0 to CICLOS_PAUSA - 1 := 0;
    signal n            : natural range 0 to 65535 := 0;
    signal intentos     : natural range 0 to 8191 := 0;
    signal v2, veloz    : std_logic := '0';
    signal r1           : std_logic_vector(7 downto 0) := x"FF";
    signal extra_r      : std_logic_vector(31 downto 0) := (others => '0');
    signal tipo_r       : std_logic_vector(1 downto 0) := "00";
    signal fallo_r      : std_logic_vector(7 downto 0) := x"00";
    signal cuadro       : std_logic_vector(47 downto 0);
    signal pedir, listo : std_logic;
    signal dato, leido  : std_logic_vector(7 downto 0);
    signal acaba        : std_logic;                     -- terminó el byte pedido
    signal enviado      : std_logic := '0';

    function numero (p : paso_t) return std_logic_vector is
    begin
        case p is
            when CMD0   => return x"0";
            when CMD8   => return x"1";
            when CMD55  => return x"2";
            when ACMD41 => return x"3";
            when CMD58  => return x"4";
            when CMD17  => return x"5";
        end case;
    end function;
begin
    with paso select cuadro <=
        x"400000000095" when CMD0,                       -- reiniciar
        x"48000001AA87" when CMD8,                       -- ¿es versión 2?
        x"770000000001" when CMD55,                      -- "viene una orden de aplicación"
        x"694000000001" when ACMD41,                     -- encender (acepta alta capacidad)
        x"7A0000000001" when CMD58,                      -- leer OCR (tipo de tarjeta)
        x"510000000001" when CMD17;                      -- leer el sector 0

    process (estado, n, cuadro, v2, paso)
    begin
        dato <= x"FF";
        if estado = ORDEN then
            dato <= cuadro(47 - 8 * (n mod 8) downto 40 - 8 * (n mod 8));
            if paso = ACMD41 and v2 = '0' and n = 1 then
                dato <= x"00";
            end if;
        end if;
    end process;

    pedir <= '1' when estado /= PAUSA and estado /= FIN and enviado = '0' else '0';
    acaba <= enviado and listo;
    cs_n  <= '1' when estado = PAUSA or estado = PULSOS or estado = SOLTAR or estado = FIN else '0';
    tipo  <= tipo_r;
    fallo <= fallo_r;
    correcto  <= '1' when estado = FIN else '0';
    escribir  <= '1' when estado = DATOS and acaba = '1' else '0';
    direccion <= to_unsigned(n mod 512, 9);
    byte      <= leido;

    process (clk)
        procedure abandonar is
        begin
            fallo_r <= numero(paso) & r1(3 downto 0);
            tipo_r  <= "00";
            estado  <= PAUSA;                            -- se vuelve a intentar
        end procedure;
    begin
        if rising_edge(clk) then
            if pedir = '1' and listo = '1' then
                enviado <= '1';
            elsif acaba = '1' then
                enviado <= '0';
            end if;

            case estado is
                when PAUSA =>
                    veloz <= '0';
                    paso  <= CMD0;
                    n     <= 0;
                    intentos <= 0;
                    if espera = CICLOS_PAUSA - 1 then
                        espera <= 0;
                        estado <= PULSOS;
                    else
                        espera <= espera + 1;
                    end if;

                when PULSOS =>                           -- 80 pulsos con la tarjeta sin seleccionar
                    if acaba = '1' then
                        if n = 9 then n <= 0; estado <= ORDEN; else n <= n + 1; end if;
                    end if;

                when ORDEN =>                            -- 6 bytes
                    if acaba = '1' then
                        if n = 5 then n <= 0; estado <= RESPUESTA; else n <= n + 1; end if;
                    end if;

                when RESPUESTA =>                        -- espera un byte con el bit 7 en 0
                    if acaba = '1' then
                        r1 <= leido;
                        if leido(7) = '0' then
                            n <= 0;
                            if (paso = CMD8 and leido = x"01") or (paso = CMD58 and leido = x"00") then
                                estado <= EXTRA;
                            elsif paso = CMD17 and leido = x"00" then
                                estado <= TESTIGO;
                            else
                                estado <= SOLTAR;
                            end if;
                        elsif n = 15 then
                            r1 <= x"FF";
                            estado <= SOLTAR;
                        else
                            n <= n + 1;
                        end if;
                    end if;

                when EXTRA =>                            -- 4 bytes más (CMD8 y CMD58)
                    if acaba = '1' then
                        extra_r <= extra_r(23 downto 0) & leido;
                        if n = 3 then n <= 0; estado <= SOLTAR; else n <= n + 1; end if;
                    end if;

                when TESTIGO =>                          -- los datos empiezan tras un byte FE
                    if acaba = '1' then
                        if leido = x"FE" then
                            n <= 0;  estado <= DATOS;
                        elsif n = 65535 then
                            abandonar;
                        else
                            n <= n + 1;
                        end if;
                    end if;

                when DATOS =>
                    if acaba = '1' then
                        if n = 511 then n <= 0; estado <= CRC; else n <= n + 1; end if;
                    end if;

                when CRC =>
                    if acaba = '1' then
                        if n = 1 then n <= 0; estado <= SOLTAR; else n <= n + 1; end if;
                    end if;

                when SOLTAR =>                           -- un byte de cortesía y decide qué sigue
                    if acaba = '1' then
                        n <= 0;
                        estado <= ORDEN;
                        case paso is
                            when CMD0 =>
                                if r1 = x"01" then paso <= CMD8; else abandonar; end if;
                            when CMD8 =>
                                if r1 = x"01" and extra_r(11 downto 0) = x"1AA" then v2 <= '1'; paso <= CMD55;
                                elsif r1 = x"05" then v2 <= '0'; paso <= CMD55;
                                else abandonar; end if;
                            when CMD55 =>
                                if r1(7 downto 1) = "0000000" then paso <= ACMD41; else abandonar; end if;
                            when ACMD41 =>
                                if r1 = x"00" then
                                    if v2 = '1' then paso <= CMD58;
                                    else tipo_r <= "01"; veloz <= '1'; paso <= CMD17; end if;
                                elsif r1 = x"01" and intentos /= 8191 then
                                    intentos <= intentos + 1;    -- todavía está arrancando
                                    paso <= CMD55;
                                else abandonar; end if;
                            when CMD58 =>
                                if r1 = x"00" then
                                    if extra_r(30) = '1' then tipo_r <= "11"; else tipo_r <= "10"; end if;
                                    veloz <= '1';
                                    paso <= CMD17;
                                else abandonar; end if;
                            when CMD17 =>
                                if r1 = x"00" then fallo_r <= x"00"; estado <= FIN; else abandonar; end if;
                        end case;
                    end if;

                when FIN =>
                    if repetir = '1' then
                        estado <= PAUSA;
                    end if;
            end case;
        end if;
    end process;

    u_spi : entity work.spi
        generic map (LENTO => LENTO, RAPIDO => RAPIDO)
        port map (clk => clk, veloz => veloz, pedir => pedir, dato => dato, listo => listo,
                  leido => leido, sck => sck, mosi => mosi, miso => miso);
end architecture;
