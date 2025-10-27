library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env;

entity mux_2to1_tb is 
end entity mux_2to1_tb;

architecture behavior of mux_2to1_tb is

    -- module declaration
    component mux_2to1 is
        port (
            sel_i   :   in  std_logic;
            a_i     :   in  std_logic_vector(3 downto 0);
            b_i     :   in  std_logic_vector(3 downto 0);
            x_o     :   out std_logic_vector(3 downto 0)
        );
    end component;

    -- test bench signals
    signal  sel_i   :   std_logic;
    signal  a_i     :   std_logic_vector(3 downto 0);
    signal  b_i     :   std_logic_vector(3 downto 0);
    signal  x_o     :   std_logic_vector(3 downto 0);

begin
    -- module instantiation
    dut : mux_2to1
     port map(
        sel_i => sel_i,
        a_i => a_i,
        b_i => b_i,
        x_o => x_o
    );

    process
    begin
        a_i <= "0101";
        b_i <= "1010";
        sel_i <= '0';
        wait for 1 ns;

        assert x_o = a_i;

        sel_i <= '1';
        wait for 1 ns;

        assert x_o = b_i;

        std.env.finish;
    end process ;

end architecture;
