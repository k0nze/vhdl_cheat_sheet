all: work

.PHONY: clean

work: mux_2to1.vhd mux_2to1_tb.vhd mux_nto1.vhd mux_nto1_tb.vhd
	nvc -a $?
	nvc -e mux_2to1_tb
	nvc -e mux_nto1_tb

sim_mux_2to1: work
	nvc -r mux_2to1_tb --wave=mux_2to1_tb.vcd

sim_mux_nto1: work
	nvc -r mux_nto1_tb --wave=mux_nto1_tb.vcd

clean:
	-rm -rf work
