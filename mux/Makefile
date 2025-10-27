all: work

.PHONY: clean

work: mux_2to1.vhd mux_2to1_tb.vhd
	nvc -a $?
	nvc -e mux_2to1_tb

sim: work
	nvc -r mux_2to1_tb --wave=mux_2to1_tb.vcd

clean:
	-rm -rf work
