SHELL := /bin/bash
.DEFAULT_GOAL := run

TB_NAME       ?= tb_top
UVM_TESTNAME  ?= spi_controller_base_test
TESTNAME      ?= $(UVM_TESTNAME)
UVM_VERBOSITY ?= UVM_LOW

LOG_DIR := ../logs

.PHONY: build compile run run_wave run_direct exec_wave clean all

# Questa's PATH/license environment is not inherited reliably by new shells.
# Source the project setup script in the same shell as every simulator command.
SETUP := . ./py_set_up.sh

$(LOG_DIR):
	mkdir -p $@

build compile:
	$(SETUP) && vmap work work && \
	vlog -sv -O0 +acc=rn -f compile.f | tee compile.log

run: | $(LOG_DIR)
	$(SETUP) && vsim -l $(LOG_DIR)/$(TESTNAME).log -assertdebug -c $(TB_NAME) \
	  +UVM_TESTNAME=$(TESTNAME) +UVM_VERBOSITY=$(UVM_VERBOSITY) \
	  -do "log -r /*; run -all;"

run_direct:
	$(SETUP) && vmap work work && \
	vlog -sv -O0 +acc=rn -f ../filelists/direct_test.f && \
	vsim -c spi_master_tb -do "run -all; quit -f"

run_wave: | $(LOG_DIR)
	$(SETUP) && vsim -debugDB -l $(LOG_DIR)/$(TESTNAME).log -voptargs=+acc -assertdebug \
	  -wlf $(TESTNAME).wlf -c $(TB_NAME) \
	  +UVM_TESTNAME=$(TESTNAME) +UVM_VERBOSITY=$(UVM_VERBOSITY) \
	  -do "log -r /$(TB_NAME)/**; run -all;"

exec_wave:
	$(SETUP) && vsim -i

all: compile run

clean:
	rm -rf work vsim.dbg *.ini *.log *.wlf transcript $(LOG_DIR)
