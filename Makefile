VERILATOR ?= verilator
UVM_HOME ?= $(HOME)/dv_workspace/libs/uvm-core
DATA_WIDTH ?= 8
DEPTH ?= 16
TEST ?= fifo_random_test
VERBOSITY ?= UVM_MEDIUM
SIM_ARGS ?=
REG_DIR := obj_dir/uvm/regression
VERILATOR_COVERAGE ?= verilator_coverage

FLAGS := \
	--timing \
	--assert \
	--coverage-user \
	--timescale 1ns/1ps \
	+define+UVM_NO_DPI \
	+incdir+$(UVM_HOME)/src \
	+incdir+tb/uvm \
	+define+FIFO_CFG_DATA_WIDTH=$(DATA_WIDTH) \
	+define+FIFO_CFG_DEPTH=$(DEPTH)

SOURCES := $(UVM_HOME)/src/uvm_pkg.sv \
	tb/fifo_if.sv \
	tb/fifo_coverage_pkg.sv \
	tb/uvm/fifo_uvm_pkg.sv \
	rtl/fifo.sv \
	tb/fifo_assertions.sv \
	tb/fifo_bind.sv

.PHONY: lint lint-uvm build-uvm sim-uvm regression

lint:
	$(VERILATOR)  $(FLAGS) --lint-only \
		--top-module tb \
		$(SOURCES) tb/fifo_tb.sv

lint-uvm:
	$(VERILATOR) $(FLAGS) --lint-only \
		--top-module fifo_uvm_tb \
		$(SOURCES) tb/fifo_uvm_tb.sv

build-uvm:
	mkdir -p obj_dir/uvm
	$(VERILATOR) $(FLAGS) --binary --trace-fst -j 2 \
		--top-module fifo_uvm_tb \
		--Mdir obj_dir/uvm \
		$(SOURCES) tb/fifo_uvm_tb.sv

sim-uvm: build-uvm
	./obj_dir/uvm/Vfifo_uvm_tb \
		+UVM_TESTNAME=$(TEST) \
		+UVM_VERBOSITY=$(VERBOSITY) \
		$(SIM_ARGS)

regression: build-uvm
	mkdir -p $(REG_DIR)

	./obj_dir/uvm/Vfifo_uvm_tb \
		+UVM_TESTNAME=fifo_random_test \
		+verilator+coverage+file+$(REG_DIR)/random.dat \
		> $(REG_DIR)/random.log 2>&1

	./obj_dir/uvm/Vfifo_uvm_tb \
		+UVM_TESTNAME=fifo_boundary_test \
		+verilator+coverage+file+$(REG_DIR)/boundary.dat \
		> $(REG_DIR)/boundary.log 2>&1 

	@for log in $(REG_DIR)/random.log $(REG_DIR)/boundary.log; do \
		if grep -Eq '^UVM_ERROR *: *0 *$$' "$$log" && \
		   grep -Eq '^UVM_FATAL *: *0 *$$' "$$log"; then \
			echo "$$log: PASS"; \
		else \
			echo "$$log: FAIL"; \
			exit 1; \
		fi; \
	done

	$(VERILATOR_COVERAGE) --write $(REG_DIR)/merged.dat \
		$(REG_DIR)/random.dat \
		$(REG_DIR)/boundary.dat

	$(VERILATOR_COVERAGE) \
		--annotate $(REG_DIR)/coverage_report \
		--annotate-min 1 \
		--annotate-all \
		--annotate-points \
		$(REG_DIR)/merged.dat
