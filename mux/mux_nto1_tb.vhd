library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.math_real.all;
use std.env;

entity mux_nto1_tb is
end entity mux_nto1_tb;

architecture behavior of mux_nto1_tb is
    -- constants
    constant DATA_WIDTH : NATURAL := 4;
    constant N : NATURAL := 6;

    -- module declaration
    component mux_nto1 is
        generic (
            DATA_WIDTH : NATURAL;
            N : NATURAL
        );
        port (
            sel_i   :   in  STD_LOGIC_VECTOR(INTEGER(ceil(log2(REAL(N))))-1 downto 0);
            a_i     :   in  STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0);
            x_o     :   out STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0)
        );
    end component;

    -- test bench signals
    signal sel_i    :   STD_LOGIC_VECTOR(INTEGER(ceil(log2(REAL(N))))-1 downto 0);
    signal a_i      :   STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0);
    signal x_o      :   STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);

begin

    -- module instantiation
    dut: mux_nto1
     generic map(
        DATA_WIDTH => DATA_WIDTH,
        N => N
    )
     port map(
        sel_i => sel_i,
        a_i => a_i,
        x_o => x_o
    );

    -- test bench implementation
    process
        variable start_bit : NATURAL;
        variable a : STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0);
    begin
        -- set all parts of a_i
        for i in 0 to N-1 loop
            start_bit := i * DATA_WIDTH;
            a(start_bit + DATA_WIDTH - 1 downto start_bit) := STD_LOGIC_VECTOR(TO_UNSIGNED(i, DATA_WIDTH));
        end loop;

        a_i <= a;

        -- test all inputs to output
        for i in 0 to N-1 loop
            sel_i <= STD_LOGIC_VECTOR(TO_UNSIGNED(i, sel_i'length));
            wait for 1 ns;

            start_bit := i * DATA_WIDTH;
            assert x_o = a(start_bit + DATA_WIDTH - 1 downto start_bit);
        end loop;

        std.env.finish;
    end process;


end architecture;
