class fifo_item #(parameter int DATA_WIDTH = 8)
    extends uvm_sequence_item;

    `uvm_object_param_utils(fifo_item #(DATA_WIDTH))

    rand bit rst;
    rand bit wr_en;
    rand bit rd_en;
    rand bit [DATA_WIDTH-1:0] data_in;

    constraint c_reset_dist {
        rst dist {0 := 95, 1 := 5};
     }

    function new(string name = "fifo_item");
        super.new(name);
    endfunction

endclass
