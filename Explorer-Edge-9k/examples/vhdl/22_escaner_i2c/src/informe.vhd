-- FPGAeduDesign · Explorer Edge-9k V1.0
-- 22 · Informe: escribe una línea de texto por el puerto serie
-- Roly S. Gutierrez Benito · MIT
-- Guía: https://github.com/FPGAeduDesign/development_boards

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity informe is
    port (
        clk      : in  std_logic;
        imprimir : in  std_logic;                     -- pulso: enviar una línea
        linea    : in  natural range 0 to 2;          -- 0 título del bus, 1 dispositivo, 2 ninguno
        bus_adc  : in  std_logic;                     -- '0' header OLED, '1' bus del ADC
        dir      : in  unsigned(6 downto 0);
        libre    : out std_logic;
        listo_tx : in  std_logic;
        enviar   : out std_logic;
        dato     : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of informe is
    constant LARGO : positive := 32;
    subtype texto_t is string(1 to LARGO);

    function hex (v : unsigned(3 downto 0)) return character is
        constant CIFRAS : string(1 to 16) := "0123456789ABCDEF";
    begin
        return CIFRAS(to_integer(v) + 1);
    end function;

    -- El nombre se deduce de la dirección: es lo más probable, no una lectura del chip
    function nombre (d : unsigned(6 downto 0)) return string is
    begin
        case to_integer(d) is
            when 16#20# to 16#27# => return "expansor PCF8574    ";
            when 16#3C# | 16#3D#  => return "OLED SSD1306        ";
            when 16#48# to 16#4B# => return "ADC ADS1115         ";
            when 16#50# to 16#57# => return "memoria EEPROM      ";
            when 16#68#           => return "reloj RTC o MPU6050 ";
            when 16#76# | 16#77#  => return "sensor BMP280       ";
            when others           => return "desconocido         ";
        end case;
    end function;

    signal activo : std_logic := '0';
    signal indice : natural range 1 to LARGO + 2 := 1;    -- texto, CR y LF
    signal frase  : texto_t;
    signal letra  : character;
begin
    process (linea, bus_adc, dir)
    begin
        case linea is
            when 0 =>
                if bus_adc = '0' then
                    frase <= "Header OLED (SCL 55, SDA 54)    ";
                else
                    frase <= "Bus del ADC (SCL 57, SDA 56)    ";
                end if;
            when 1 =>
                frase <= "  0x" & hex("0" & dir(6 downto 4)) & hex(dir(3 downto 0)) & "  " & nombre(dir) & "    ";
            when 2 =>
                frase <= "  sin dispositivos              ";
        end case;
    end process;

    process (clk)
    begin
        if rising_edge(clk) then
            if activo = '0' then
                indice <= 1;
                activo <= imprimir;
            elsif listo_tx = '1' then                 -- el carácter actual ya fue tomado
                if indice = LARGO + 2 then
                    activo <= '0';
                else
                    indice <= indice + 1;
                end if;
            end if;
        end if;
    end process;

    letra  <= frase(indice) when indice <= LARGO else
              CR            when indice = LARGO + 1 else
              LF;
    dato   <= std_logic_vector(to_unsigned(character'pos(letra), 8));
    enviar <= activo;
    libre  <= not activo and not imprimir;
end architecture;
