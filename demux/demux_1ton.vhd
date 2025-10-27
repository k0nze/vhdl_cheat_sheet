library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.math_real.all;

entity demux_1ton is
    generic (
        DATA_WIDTH : NATURAL := 4;
        N : NATURAL := 2
    );
    port (
        sel_i   :   in  STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(N))))-1 downto 0);
        a_i     :   in  STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
        x_o     :   out STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0)
    );
end entity;

architecture behavior of demux_1ton is
begin
    process(all)
        variable start_bit : NATURAL := 0;
        variable x : STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0);
    begin
        for i in 0 to N-1 loop
            start_bit := i * DATA_WIDTH;

            if (sel_i = STD_LOGIC_VECTOR(TO_UNSIGNED(i, sel_i'length))) then
                x(start_bit + DATA_WIDTH-1 downto start_bit) := a_i;
            else
                x(start_bit + DATA_WIDTH-1 downto start_bit) := STD_LOGIC_VECTOR(TO_UNSIGNED(0, DATA_WIDTH));
            end if;

        end loop;

        x_o <= x;
    end process;
end architecture;
