bind fifo fifo_assertions #(
    .DATA_WIDTH(DATA_WIDTH)
) u_fifo_assertions (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty),
    .rd_valid(rd_valid)
);
