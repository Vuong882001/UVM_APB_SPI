SHELL := /bin/bash
.DEFAULT_GOAL := run

TB_NAME       ?= tb_top
UVM_TESTNAME  ?= spi_controller_base_test
TESTNAME      ?= $(UVM_TESTNAME)
UVM_VERBOSITY ?= UVM_LOW

#.PHONY: build compile run run_wave run_direct exec_wave clean all

build compile:
	vmap work work; \
	vlog -sv -O0 +acc=rn -f compile.f 2>&1 | tee compile.log

run:
	vsim -l $(TESTNAME).log -assertdebug -c $(TB_NAME) \
	  +UVM_TESTNAME=$(TESTNAME) +UVM_VERBOSITY=$(UVM_VERBOSITY) \
	  -do "log -r /*; run -all;"

run_direct:
	vmap work work; \
	vlog -sv -O0 +acc=rn -f ../filelists/direct_test.f; \
	vsim -c spi_master_tb -do "run -all; quit -f"

run_wave:
	vsim -debugDB -l $(TESTNAME).log -voptargs=+acc -assertdebug \
	  -wlf $(TESTNAME).wlf -c $(TB_NAME) \
	  +UVM_TESTNAME=$(TESTNAME) +UVM_VERBOSITY=$(UVM_VERBOSITY) \
	  -do "log -r /$(TB_NAME)/**; run -all;"

exec_wave:
	vsim -i

all: compile run

clean:
	rm -rf work vsim.dbg *.ini *.log *.wlf transcript
