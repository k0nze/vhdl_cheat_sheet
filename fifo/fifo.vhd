library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.math_real.all;

entity fifo is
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
end entity fifo;

architecture behavior of fifo is
    -- internal storage
    type mem_array is array(LENGTH-1 downto 0) of STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
    signal mem: mem_array;

begin
    process(clk_i, rst_n_i)
        variable head_ptr   : INTEGER := 0;
        variable tail_ptr   : INTEGER := -1;
        variable data_valid : BOOLEAN := false;
        variable ready      : BOOLEAN := true;
    begin
        -- reset logic
        if rst_n_i = '0' then
            head_ptr := 0;
            tail_ptr := -1;
            data_valid := false;
            ready := true;

            ready_o <= '0';
            data_o <= STD_LOGIC_VECTOR(TO_UNSIGNED(0, DATA_WIDTH));
            data_valid_o <= '0';

            -- reset memory
            for addr in LENGTH-1 downto 0 loop
                mem(addr) <= STD_LOGIC_VECTOR(TO_UNSIGNED(0, DATA_WIDTH));
            end loop;

        -- fifo logic
        elsif rising_edge(clk_i) then

            -- ready equals "not full"
            ready := (head_ptr /= tail_ptr);
            data_valid := (tail_ptr /= -1);

            -- set data_o to value at tail_ptr or 0 if fifo is empty
            if data_valid then
                data_o <= mem(tail_ptr);
            else
                data_o <= STD_LOGIC_VECTOR(TO_UNSIGNED(0, DATA_WIDTH));
            end if;

            -- data is retrieved from the output and the fifo is not empty
            if data_valid and (ready_i = '1') then
                if ((tail_ptr + 1) mod LENGTH) = head_ptr then
                    tail_ptr := -1;
                else
                    tail_ptr := ((tail_ptr + 1) mod LENGTH);
                end if;
            end if;

            -- new data is available at the input and fifo has space
            if ready and (data_valid_i = '1')then
                mem(head_ptr) <= data_i;

                -- advance head_ptr
                head_ptr := (head_ptr + 1) mod LENGTH;

                -- if the fifo is empty the tail_ptr is set to -1
                -- therefore it must be set to the element that was just inserted
                if tail_ptr = -1 then
                    tail_ptr := head_ptr-1;
                end if;
            end if;

            ready_o <= '1' when ready else '0';
            data_valid_o <= '1' when data_valid else '0';

        end if;

    end process;
end architecture;
