class fifo_observation #(parameter int DATA_WIDTH = 8)
    extends uvm_sequence_item;

    `uvm_object_param_utils(fifo_observation #(DATA_WIDTH))

    logic rst;
    logic wr_en;
    logic rd_en;
    logic [DATA_WIDTH-1:0] data_in;
    logic full_before;
    logic empty_before;

    logic full_after;
    logic empty_after;
    logic rd_valid;
    logic [DATA_WIDTH-1:0] data_out;

    function new(string name = "fifo_observation");
        super.new(name);
    endfunction

endclass
