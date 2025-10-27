library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env;

entity mux_2to1_tb is 
end entity mux_2to1_tb;

architecture behavior of mux_2to1_tb is

    constant DATA_WIDTH : integer := 6;

    -- module declaration
    component mux_2to1 is
        generic (
            DATA_WIDTH : integer
        );
        port (
            sel_i   :   in  std_logic;
            a_i     :   in  std_logic_vector(DATA_WIDTH-1 downto 0);
            b_i     :   in  std_logic_vector(DATA_WIDTH-1 downto 0);
            x_o     :   out std_logic_vector(DATA_WIDTH-1 downto 0)
        );
    end component;

    -- test bench signals
    signal  sel_i   :   std_logic;
    signal  a_i     :   std_logic_vector(DATA_WIDTH-1 downto 0);
    signal  b_i     :   std_logic_vector(DATA_WIDTH-1 downto 0);
    signal  x_o     :   std_logic_vector(DATA_WIDTH-1 downto 0);

begin
    -- module instantiation
    dut : mux_2to1
    generic map(
        DATA_WIDTH => DATA_WIDTH
    )
    port map(
        sel_i => sel_i,
        a_i => a_i,
        b_i => b_i,
        x_o => x_o
    );

    process
    begin
        a_i <= (DATA_WIDTH-4-1 downto 0 => '0') & "0101";
        b_i <= (DATA_WIDTH-4-1 downto 0 => '0') & "1010";
        sel_i <= '0';
        wait for 1 ns;

        assert x_o = a_i;

        sel_i <= '1';
        wait for 1 ns;

        assert x_o = b_i;

        std.env.finish;
    end process ;

end architecture;
