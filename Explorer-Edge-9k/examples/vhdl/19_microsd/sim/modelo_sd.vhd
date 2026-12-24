-- 19 · Modelo sencillo de una tarjeta SDHC en modo SPI, solo para simular

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity modelo_sd is
    port (
        cs_n, sck, mosi : in  std_logic;
        miso            : out std_logic
    );
end entity;

architecture sim of modelo_sd is
begin
    process
        type cola_t is array (0 to 600) of std_logic_vector(7 downto 0);
        variable cola          : cola_t;
        variable total, sale_i : natural := 0;
        variable entra, sale   : std_logic_vector(7 downto 0) := x"FF";
        variable orden         : std_logic_vector(47 downto 0);
        variable bits, n, arranques : natural := 0;

        procedure pon (b : std_logic_vector(7 downto 0)) is
        begin
            cola(total) := b;
            total := total + 1;
        end procedure;
    begin
        miso <= '1';
        loop
            wait on sck, cs_n;
            if cs_n = '1' then
                bits := 0; n := 0; total := 0; sale_i := 0; miso <= '1';
            elsif rising_edge(sck) then
                entra := entra(6 downto 0) & mosi;
                bits := bits + 1;
                if bits = 8 then
                    bits := 0;
                    if total = 0 and (n > 0 or entra(7 downto 6) = "01") then
                        orden := orden(39 downto 0) & entra;
                        n := n + 1;
                        if n = 6 then
                            n := 0; sale_i := 0;
                            pon(x"FF");
                            case to_integer(unsigned(orden(45 downto 40))) is
                                when 0  => pon(x"01");
                                when 8  => pon(x"01"); pon(x"00"); pon(x"00"); pon(x"01"); pon(x"AA");
                                when 55 => pon(x"01");
                                when 41 =>
                                    arranques := arranques + 1;
                                    if arranques < 3 then pon(x"01"); else pon(x"00"); end if;
                                when 58 => pon(x"00"); pon(x"C0"); pon(x"FF"); pon(x"80"); pon(x"00");
                                when 17 =>
                                    pon(x"00"); pon(x"FF"); pon(x"FE");
                                    for i in 0 to 511 loop
                                        if i = 510 then pon(x"55");
                                        elsif i = 511 then pon(x"AA");
                                        else pon(std_logic_vector(to_unsigned((i + 16#EB#) mod 256, 8)));
                                        end if;
                                    end loop;
                                    pon(x"12"); pon(x"34");
                                when others =>
                                    assert false report "Orden no esperada: la tarjeta solo debe leerse" severity failure;
                            end case;
                        end if;
                    end if;
                end if;
            elsif falling_edge(sck) then
                if bits = 0 then
                    if sale_i < total then
                        sale := cola(sale_i); sale_i := sale_i + 1;
                    else
                        sale := x"FF"; total := 0; sale_i := 0;
                    end if;
                end if;
                miso <= sale(7 - bits);
            end if;
        end loop;
    end process;
end architecture;
