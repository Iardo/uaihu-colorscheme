-- comment
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
    generic (
        WIDTH     : integer := 8;
        MAX_COUNT : integer := 10
    );
    port (
        clk      : in  std_logic;
        reset_n  : in  std_logic;
        enable   : in  std_logic;
        count    : out std_logic_vector(WIDTH - 1 downto 0);
        overflow : out std_logic
    );
end entity counter;

architecture behavioral of counter is
    type state_type is (IDLE, RUN, DONE);
    signal state      : state_type := IDLE;
    signal count_reg  : unsigned(WIDTH - 1 downto 0) := (others => '0');
    constant LIMIT    : unsigned(WIDTH - 1 downto 0) := x"FF";

    function square(value : integer) return integer is
    begin
        return value * value;
    end function square;
begin
    count <= std_logic_vector(count_reg);
    overflow <= '1' when count_reg = to_unsigned(MAX_COUNT, WIDTH) else '0';

    process (clk, reset_n)
        variable total : integer range 0 to 255 := 0;
    begin
        if reset_n = '0' then
            count_reg <= (others => '0');
            state <= IDLE;
        elsif rising_edge(clk) then
            case state is
                when IDLE =>
                    if enable = '1' and count_reg /= LIMIT then
                        state <= RUN;
                    end if;
                when RUN =>
                    count_reg <= count_reg + 1;
                    total := square(3) mod 7;
                when others =>
                    state <= IDLE;
            end case;
        end if;
    end process;

    gen : for i in 0 to 3 generate
        assert count_reg(i) = '0' report "Bit set" severity warning;
    end generate gen;
end architecture behavioral;
