SRC=fifo.vhd fifo_tb.vhd
TB=fifo_tb

all: work

.PHONY: clean

work: $(SRC)
	nvc -a $?
	nvc -e $(TB)

sim: work
	nvc -r $(TB) --dump-arrays --wave=$(TB).vcd

clean:
	-rm -rf work
