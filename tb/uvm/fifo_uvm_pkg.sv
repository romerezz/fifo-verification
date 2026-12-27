package fifo_uvm_pkg;
    timeunit 1ns;
    timeprecision 1ps;

    import uvm_pkg::*;

    `include "uvm_macros.svh"
    `include "fifo_item.svh"
    `include "fifo_random_seq.svh"
    `include "fifo_driver.svh"
    `include "fifo_observation.svh"
    `include "fifo_monitor.svh"
    `include "fifo_agent.svh"
    `include "fifo_env.svh"
endpackage
