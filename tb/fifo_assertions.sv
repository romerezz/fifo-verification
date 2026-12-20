module fifo_assertions #(
    parameter int DATA_WIDTH = 8
)(
    input  logic                  clk,
    input  logic                  rst,
    input  logic                  wr_en,
    input  logic                  rd_en,
    input  logic [DATA_WIDTH-1:0]  data_in,
    
    input  logic                  full,
    input  logic                  empty,
    input  logic                   rd_valid,
    input  logic [DATA_WIDTH-1:0]  data_out
);  
    timeunit 1ns;
    timeprecision 1ps;

    a_full_empty_mutex: assert property (
        @(posedge clk)
        !(empty && full)
    ) else $error("FIFO cannot be full and empty simultaneously");

    a_reset_state: assert property (
        @(posedge clk)
        rst |=> (empty && !full && !rd_valid && (data_out == '0))
    ) else $error("FIFO outputs are incorrect after reset");

    a_read_valid: assert property (
        @(posedge clk)
        (!rst && !empty && rd_en) |=> rd_valid
    ) else $error("rd_valid was not asserted after an accepted read request");

    a_no_read_valid: assert property (
        @(posedge clk)
        (rst || empty || !rd_en) |=> !rd_valid
    ) else $error("rd_valid asserted without an accepted read request");

    a_data_out_stable: assert property (
        @(posedge clk)
        (!rst && (empty || !rd_en)) |=> $stable(data_out)
    ) else $error("data_out changed without an accepted read request");
    
    a_full_hold: assert property (
        @(posedge clk)
        (!rst && full && !rd_en) |=> full
    ) else $error("FIFO did not remain full without a read request");

    a_empty_hold: assert property (
        @(posedge clk)
        (!rst && empty && !wr_en) |=> empty
    ) else $error("FIFO did not remain empty without a write request");

    a_empty_to_nonempty: assert property (
        @(posedge clk)
        (!rst && empty && wr_en) |=> !empty
    ) else $error("FIFO remained empty after an accepted write request");

    a_full_to_nonfull: assert property (
        @(posedge clk)
        (!rst && full && rd_en) |=> !full
    ) else $error("FIFO remained full after an accepted read request");

    a_partial_hold_on_simultaneous_rw: assert property (
        @(posedge clk)
        (!rst && !full && !empty && rd_en && wr_en) |=> (!full && !empty)
    ) else $error("FIFO left partial occupancy during simultaneous read and write");








endmodule
