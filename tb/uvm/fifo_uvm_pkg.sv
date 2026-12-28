package fifo_uvm_pkg;
    timeunit 1ns;
    timeprecision 1ps;

    import uvm_pkg::*;
    import fifo_coverage_pkg::*;

    localparam int FIFO_DATA_WIDTH = `FIFO_CFG_DATA_WIDTH;
    localparam int FIFO_DEPTH = `FIFO_CFG_DEPTH;

    `include "uvm_macros.svh"
    `include "fifo_item.svh"
    `include "fifo_random_seq.svh"
    `include "fifo_boundary_seq.svh"
    `include "fifo_driver.svh"
    `include "fifo_observation.svh"
    `include "fifo_monitor.svh"
    `include "fifo_scoreboard.svh"
    `include "fifo_coverage_subscriber.svh"
    `include "fifo_agent.svh"
    `include "fifo_env.svh"
    `include "fifo_base_test.svh"
    `include "fifo_random_test.svh"
    `include "fifo_boundary_test.svh"
endpackage
