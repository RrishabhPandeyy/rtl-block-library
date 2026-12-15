VERILATOR = verilator
VFLAGS    = -Wall --sv --timing
RTL_SRCS  = $(wildcard rtl/*.sv)

.PHONY: lint sim regress clean

lint:
	$(VERILATOR) --lint-only -Wall --sv $(RTL_SRCS)

sim:
	$(VERILATOR) --binary $(VFLAGS) -j 0 rtl/smoke_inv.sv tb/tb_smoke_inv.sv -o Vsmoke_inv
	./obj_dir/Vsmoke_inv

regress: lint sim

clean:
	rm -rf obj_dir *.vcd *.fst
