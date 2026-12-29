module fifo_uvm_tb;

    timeunit 1ns;
    timeprecision 1ps;

    import uvm_pkg::*;
    import fifo_uvm_pkg::*;

    localparam int DATA_WIDTH = FIFO_DATA_WIDTH;
    localparam int DEPTH = FIFO_DEPTH;

    logic clk;

    fifo_if #(
        .DATA_WIDTH(DATA_WIDTH)
    ) fifo_if_i (
        .clk(clk)
    );

    fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH     (DEPTH)
    ) dut (
        .clk(fifo_if_i.clk),
        .rst(fifo_if_i.rst),
        .wr_en(fifo_if_i.wr_en),
        .rd_en(fifo_if_i.rd_en),
        .data_in(fifo_if_i.data_in),

        .full(fifo_if_i.full),
        .empty(fifo_if_i.empty),
        .rd_valid(fifo_if_i.rd_valid),
        .data_out(fifo_if_i.data_out)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        fifo_if_i.rst = 1'b1;
        fifo_if_i.wr_en = 1'b0;
        fifo_if_i.rd_en = 1'b0;
        fifo_if_i.data_in = '0;

        uvm_config_db #(virtual fifo_if #(DATA_WIDTH).drv)::set(
            null,
            "uvm_test_top.env.agent.driver",
            "vif",
            fifo_if_i.drv
        );

        uvm_config_db #(virtual fifo_if #(DATA_WIDTH).mon)::set(
            null,
            "uvm_test_top.env.agent.monitor",
            "vif",
            fifo_if_i.mon
        );

        run_test("fifo_random_test");

    end

    initial begin
        if ($test$plusargs("DUMP_WAVES")) begin
            $dumpfile("obj_dir/uvm/fifo.fst");
            $dumpvars(0, fifo_uvm_tb);
        end
    end
endmodule
