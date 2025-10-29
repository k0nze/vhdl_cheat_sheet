library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity fifo_tb is
end entity fifo_tb;

architecture behavior of fifo_tb is

    -- constants
    constant DATA_WIDTH : NATURAL := 4;
    constant LENGTH : NATURAL := 4;
    constant CLK_PERIOD : time := 10 ns;

    -- module declaration
    component fifo is
    generic(
        DATA_WIDTH  :   NATURAL := 4;
        LENGTH      :   NATURAL := 4
    );
    port (
        clk_i           :   in  STD_LOGIC;
        rst_n_i         :   in  STD_LOGIC;
        ready_o         :   out STD_LOGIC;
        data_i          :   in  STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
        data_valid_i    :   in  STD_LOGIC;
        ready_i         :   in  STD_LOGIC;
        data_o          :   out STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
        data_valid_o    :   out STD_LOGIC
    );
    end component;

    -- test bench signals
    signal clk_i        :   STD_LOGIC := '0';
    signal rst_n_i      :   STD_LOGIC := '0';
    signal ready_o      :   STD_LOGIC;
    signal data_i       :   STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
    signal data_valid_i :   STD_LOGIC;
    signal ready_i      :   STD_LOGIC := '0';
    signal data_o       :   STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
    signal data_valid_o :   STD_LOGIC;

begin

    -- module instantiation
    dut: fifo
     generic map(
        DATA_WIDTH => DATA_WIDTH,
        LENGTH => LENGTH
    )
     port map(
        clk_i => clk_i,
        rst_n_i => rst_n_i,
        ready_o => ready_o,
        data_i => data_i,
        data_valid_i => data_valid_i,
        ready_i => ready_i,
        data_o => data_o,
        data_valid_o => data_valid_o
    );

    clk_process: process
    begin
        while true loop
            clk_i <= '0';
            wait for CLK_PERIOD / 2;
            clk_i <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    stim_process: process
    begin
        -- reset
        wait for CLK_PERIOD;
        rst_n_i <= '1';
        wait for CLK_PERIOD/2;
        wait for CLK_PERIOD;

        -- insert values until full
        data_i <= "0101";
        data_valid_i <= '1';
        wait for CLK_PERIOD;

        data_i <= "0000";
        data_valid_i <= '0';
        wait for CLK_PERIOD;

        data_i <= "1010";
        data_valid_i <= '1';
        wait for CLK_PERIOD;

        data_i <= "0110";
        data_valid_i <= '1';
        wait for CLK_PERIOD;

        data_i <= "0000";
        data_valid_i <= '0';
        wait for CLK_PERIOD;

        data_i <= "1110";
        data_valid_i <= '1';
        wait for CLK_PERIOD;

        data_i <= "0000";
        data_valid_i <= '0';
        wait for CLK_PERIOD;

        -- retrieve values until empty
        ready_i <= '1';
        wait for CLK_PERIOD;

        ready_i <= '0';
        wait for CLK_PERIOD;

        ready_i <= '1';
        wait for CLK_PERIOD;
        wait for CLK_PERIOD;

        ready_i <= '0';
        wait for CLK_PERIOD;

        ready_i <= '1';
        wait for CLK_PERIOD;

        ready_i <= '0';
        wait for CLK_PERIOD;

        -- reset
        rst_n_i <= '0';
        wait for CLK_PERIOD;

        rst_n_i <= '1';
        wait for CLK_PERIOD;

        -- mix
        data_i <= "0001";
        data_valid_i <= '1';
        wait for CLK_PERIOD;

        data_i <= "0010";
        data_valid_i <= '1';

        ready_i <= '1';
        wait for CLK_PERIOD;

        data_i <= "0011";
        data_valid_i <= '1';

        ready_i <= '0';
        wait for CLK_PERIOD;

        data_i <= "0000";
        data_valid_i <= '0';
        wait for CLK_PERIOD;

        ready_i <= '1';
        wait for CLK_PERIOD;
        wait for CLK_PERIOD;

        ready_i <= '0';
        wait for CLK_PERIOD;

        wait for 5*CLK_PERIOD;
        std.env.finish;
    end process;


end architecture;
