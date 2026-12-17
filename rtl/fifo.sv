module fifo #(
    parameter int DATA_WIDTH = 8,
    parameter int DEPTH      = 16
)(
    input  logic                  clk,
    input  logic                  rst,
    input  logic                  wr_en,
    input  logic                  rd_en,
    input  logic [DATA_WIDTH-1:0]  data_in,

    output logic                  full,
    output logic                  empty,
    output logic                  rd_valid,
    output logic [DATA_WIDTH-1:0]  data_out
);  
    timeunit 1ns;
    timeprecision 1ps;
    logic [DATA_WIDTH-1:0] mem [0:DEPTH-1];
    localparam int PTR_WIDTH = $clog2(DEPTH);
    localparam int COUNT_WIDTH = $clog2(DEPTH + 1);

    logic [PTR_WIDTH-1:0] wr_ptr;
    logic [PTR_WIDTH-1:0] rd_ptr;
    logic [COUNT_WIDTH-1:0] count;
    logic wr_accept;
    logic rd_accept;
    
    assign empty = (count == '0);
    assign full  = (count == COUNT_WIDTH'(DEPTH));
    assign wr_accept = wr_en && !full && !rst;
    assign rd_accept = rd_en && !empty && !rst;

    always_ff @(posedge clk) begin
        if (rst) begin
            wr_ptr <= '0;
        end
        else if (wr_accept) begin
            mem[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + PTR_WIDTH'(1);
        end
    end

    always_ff @(posedge clk) begin
        rd_valid <= rd_accept;

        if (rst) begin
            rd_ptr <= '0;
            data_out <= '0;
        end
        else if (rd_accept) begin
            data_out <= mem[rd_ptr];
            rd_ptr <= rd_ptr + PTR_WIDTH'(1);
        end
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            count <= '0;
        end
        else begin
            case({wr_accept, rd_accept}) 
                2'b10: count <= count + COUNT_WIDTH'(1);
                2'b01: count <= count - COUNT_WIDTH'(1);
                default: begin 
                // Hold current count
                end
            endcase
        end
    end
endmodule
