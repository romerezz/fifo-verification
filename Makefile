VERILATOR ?= verilator
UVM_HOME ?= $(HOME)/dv_workspace/libs/uvm-core
DATA_WIDTH ?= 8
DEPTH ?= 16
TEST ?= fifo_random_test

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

.PHONY: lint lint-uvm sim-uvm

lint:
	$(VERILATOR)  $(FLAGS) --lint-only \
		--top-module tb \
		$(SOURCES) tb/fifo_tb.sv

lint-uvm:
	$(VERILATOR) $(FLAGS) --lint-only \
		--top-module fifo_uvm_tb \
		$(SOURCES) tb/fifo_uvm_tb.sv

sim-uvm:
	mkdir -p obj_dir/uvm
	$(VERILATOR) $(FLAGS) --binary -j 2 \
		--top-module fifo_uvm_tb \
		--Mdir obj_dir/uvm \
		$(SOURCES) tb/fifo_uvm_tb.sv
	./obj_dir/uvm/Vfifo_uvm_tb +UVM_TESTNAME=$(TEST)
