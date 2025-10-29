library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.math_real.all;

entity demux_1ton_tb is
end entity demux_1ton_tb;

architecture behavior of demux_1ton_tb is
    -- constants
    constant DATA_WIDTH : NATURAL := 4;
    constant N : NATURAL := 5;

    -- module declaration
    component demux_1ton is
    generic (
        DATA_WIDTH : NATURAL;
        N : NATURAL
    );
    port (
        sel_i   :   in  STD_LOGIC_VECTOR(INTEGER(ceil(log2(REAL(N))))-1 downto 0);
        a_i     :   in  STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
        x_o     :   out STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0)
    );
    end component;

    -- test bench signals
    signal sel_i    :   STD_LOGIC_VECTOR(INTEGER(ceil(log2(REAL(N))))-1 downto 0);
    signal a_i      :   STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
    signal x_o      :   STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0);

begin
    -- module instantiation
    demux_1ton_inst: demux_1ton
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
        variable start_bit : NATURAL := 0;
        variable a : STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
    begin
        a := STD_LOGIC_VECTOR(TO_UNSIGNED(INTEGER'value("0101"), a_i'length));

        a_i <= a;

        for i in 0 to N-1 loop
            sel_i <= STD_LOGIC_VECTOR(TO_UNSIGNED(i, sel_i'length));
            wait for 1 ns;

            for j in 0 to N-1 loop
                start_bit := j*DATA_WIDTH;

                if (sel_i = STD_LOGIC_VECTOR(TO_UNSIGNED(j, sel_i'length))) then
                    assert x_o(start_bit + DATA_WIDTH - 1 downto start_bit) = a_i;
                else
                    assert x_o(start_bit + DATA_WIDTH - 1 downto start_bit) = STD_LOGIC_VECTOR(TO_UNSIGNED(0,a_i'length));
                end if;
            end loop;
        end loop;

        std.env.finish;
    end process;

end architecture;
