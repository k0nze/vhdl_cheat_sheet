library IEEE;
use IEEE.std_logic_1164.all;

entity mux_2to1 is
    generic (
       DATA_WIDTH : INTEGER := 4
    );
    port (
        sel_i   :   in  STD_LOGIC;
        a_i     :   in  STD_LOGIC_VECTOR (DATA_WIDTH-1 downto 0);
        b_i     :   in  STD_LOGIC_VECTOR (DATA_WIDTH-1 downto 0);
        x_o     :   out STD_LOGIC_VECTOR (DATA_WIDTH-1 downto 0)
    );
end entity;

architecture behavior of mux_2to1 is
begin
    x_o <= a_i when (sel_i = '0') else b_i;
end;

