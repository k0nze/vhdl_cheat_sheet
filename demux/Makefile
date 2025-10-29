SRC=demux_1ton.vhd demux_1ton_tb.vhd
TB=demux_1ton_tb

all: work

.PHONY: clean

work: $(SRC)
	nvc -a $?
	nvc -e $(TB)

sim: work
	nvc -r $(TB) --wave=$(TB).vcd

clean:
	-rm -rf work
