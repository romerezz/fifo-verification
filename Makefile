VERILATOR ?= verilator
UVM_HOME ?= $(HOME)/dv_workspace/libs/uvm-core

FLAGS := --lint-only \
	--timing \
	--assert \
	--coverage-user \
	--top-module tb \
	--timescale 1ns/1ps \
	+define+UVM_NO_DPI \
	+incdir+$(UVM_HOME)/src \
	+incdir+tb/uvm

SOURCES := $(UVM_HOME)/src/uvm_pkg.sv \
	tb/fifo_if.sv \
	tb/uvm/fifo_uvm_pkg.sv \
	rtl/fifo.sv \
	tb/fifo_assertions.sv \
	tb/fifo_bind.sv \
	tb/fifo_coverage_pkg.sv \
	tb/fifo_tb.sv

.PHONY: lint

lint:
	$(VERILATOR)  $(FLAGS) $(SOURCES)
