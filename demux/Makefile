all: work

.PHONY: clean

work: demux_1ton.vhd demux_1ton_tb.vhd
	nvc -a $?
	nvc -e demux_1ton_tb

sim: work
	nvc -r demux_1ton_tb --wave=demux_1ton_tb.vcd

clean:
	-rm -rf work
