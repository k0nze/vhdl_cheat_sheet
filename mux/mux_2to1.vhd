library ieee;
use ieee.std_logic_1164.all;

entity mux_2to1 is
    port (
        sel_i   :   in  std_logic;
        a_i     :   in  std_logic_vector (3 downto 0);
        b_i     :   in  std_logic_vector (3 downto 0);
        x_o     :   out std_logic_vector (3 downto 0)
    );
end entity;

architecture behavior of mux_2to1 is
begin
    x_o <= a_i when (sel_i = '0') else b_i;
end;

