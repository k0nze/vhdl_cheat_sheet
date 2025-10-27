library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.math_real.all;

entity mux_nto1 is
    generic (
        DATA_WIDTH : NATURAL := 4;
        N : NATURAL := 2
    );
    port (
        sel_i   :   in STD_LOGIC_VECTOR(INTEGER(ceil(log2(REAL(N))))-1 downto 0);
        a_i     :   in STD_LOGIC_VECTOR(DATA_WIDTH*N-1 downto 0);
        x_o     :   out STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0)
    );
end entity;

architecture behavior of mux_nto1 is
begin
    process(all)
        variable start_bit : NATURAL;
        variable slice : STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
        variable sel_int : NATURAL;
    begin
        sel_int := TO_INTEGER(UNSIGNED(sel_i));
        start_bit := sel_int * DATA_WIDTH;
        slice := a_i(start_bit + DATA_WIDTH -1 downto start_bit);

        x_o <= slice;
    end process;
end;

