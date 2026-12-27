class fifo_random_seq #(parameter int DATA_WIDTH = 8)
    extends uvm_sequence #(fifo_item #(DATA_WIDTH));

    `uvm_object_param_utils(fifo_random_seq #(DATA_WIDTH))

    int unsigned num_items = 100;

    function new(string name = "fifo_random_seq");
        super.new(name);
    endfunction

    virtual task body();
         fifo_item #(DATA_WIDTH) item;

        repeat (num_items) begin
            item = fifo_item #(DATA_WIDTH)::type_id::create("item");

            start_item(item);

            if (item.randomize() == 0)
                `uvm_fatal("RAND_FAIL", "Randomization failed")

            finish_item(item);
        end
    endtask
endclass
