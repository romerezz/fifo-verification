module tb;
    timeunit 1ns;
    timeprecision 1ps;

    localparam int DATA_WIDTH = 8;
    localparam int DEPTH = 4;

    logic clk, rst, wr_en, rd_en, full, empty, rd_valid;
    logic [DATA_WIDTH-1:0] data_in, data_out;

    fifo #(
    .DATA_WIDTH(DATA_WIDTH),
    .DEPTH      (DEPTH)
    ) dut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),

    .full(full),
    .empty(empty),
    .rd_valid(rd_valid),
    .data_out(data_out)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    wr_en = 1'b0;
    rd_en = 1'b0;
    data_in = '0;
    rst = 1'b0;

    repeat (2) @(negedge clk);

    rst = 1'b0;

    assert (empty && !full && !rd_valid && (data_out == '0))
    else begin
        $error("Reset failed");
    end 

    wr_en = 1'b1;
    data_in = 8'hA5;

    @(negedge clk);

    assert (!empty && !full)
    else begin
        $error("Enqueue failed");
    end 

    wr_en = 1'b0;
    rd_en = 1'b1;

    @(negedge clk);

    assert (empty && !full && rd_valid && (data_out == 8'hA5))
    else begin
        $error("Dequeue failed");
    end 

    rd_en = 1'b0;

    @(negedge clk);

    assert (!rd_valid && (data_out == 8'hA5))
    else begin
        $error("Output stability or rd_valid check failed");
    end 

    $finish;
end



endmodule
