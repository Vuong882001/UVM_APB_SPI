SHELL := /bin/bash
.DEFAULT_GOAL := run

TB_NAME       ?= tb_top
UVM_TESTNAME  ?= spi_controller_base_test
TESTNAME      ?= $(UVM_TESTNAME)
UVM_VERBOSITY ?= UVM_LOW

LOG_DIR := ../logs

#.PHONY: build compile run run_wave run_direct exec_wave clean all

$(LOG_DIR):
	mkdir -p $@

build compile:
	vmap work work; \
	vlog -sv -O0 +acc=rn -f compile.f | tee compile.log

run: | $(LOG_DIR)
	vsim -l $(LOG_DIR)/$(TESTNAME).log -assertdebug -c $(TB_NAME) \
	  +UVM_TESTNAME=$(TESTNAME) +UVM_VERBOSITY=$(UVM_VERBOSITY) \
	  -do "log -r /*; run -all;"

run_direct:
	vmap work work; \
	vlog -sv -O0 +acc=rn -f ../filelists/direct_test.f; \
	vsim -c spi_master_tb -do "run -all; quit -f"

run_wave: | $(LOG_DIR)
	vsim -debugDB -l $(LOG_DIR)/$(TESTNAME).log -voptargs=+acc -assertdebug \
	  -wlf $(TESTNAME).wlf -c $(TB_NAME) \
	  +UVM_TESTNAME=$(TESTNAME) +UVM_VERBOSITY=$(UVM_VERBOSITY) \
	  -do "log -r /$(TB_NAME)/**; run -all;"

exec_wave:
	vsim -i

all: compile run

clean:
	rm -rf work vsim.dbg *.ini *.log *.wlf transcript $(LOG_DIR)
