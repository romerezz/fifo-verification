interface fifo_if #(parameter int DATA_WIDTH = 8) (input logic clk);

    timeunit 1ns;
    timeprecision 1ps;

    logic                   rst;
    logic                   wr_en;
    logic                   rd_en;
    logic [DATA_WIDTH-1:0]  data_in;
    
    logic                   full;
    logic                   empty;
    logic                   rd_valid;
    logic [DATA_WIDTH-1:0]  data_out;
 
    modport drv (
        input clk,
        output rst, wr_en, rd_en, data_in
    );

    modport mon (
        input clk, rst, wr_en, rd_en, data_in,
                empty, full, rd_valid, data_out
    );

endinterface
