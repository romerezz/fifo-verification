class fifo_boundary_seq #(
    parameter int DATA_WIDTH = 8,
    parameter int DEPTH = 16
) extends uvm_sequence #(fifo_item #(DATA_WIDTH));

    `uvm_object_param_utils(fifo_boundary_seq #(DATA_WIDTH, DEPTH))

    function new(string name = "fifo_boundary_seq");
        super.new(name);
    endfunction

    task send_item(
        bit rst,
        bit wr_en,
        bit rd_en,
        bit [DATA_WIDTH-1:0] data_in = '0
    );
        fifo_item #(DATA_WIDTH) item =
            fifo_item #(DATA_WIDTH)::type_id::create("item");

        start_item(item);

        item.rst = rst;
        item.wr_en = wr_en;
        item.rd_en = rd_en;
        item.data_in = data_in;

        finish_item(item);
    endtask

    virtual task body();
        bit [DATA_WIDTH-1:0] data = DATA_WIDTH'(DEPTH + 1);

        send_item(1, 0, 0);
        send_item(0, 0, 0);

        for (int i = 1; i <= DEPTH; i++) begin
            send_item(0, 1, 0, DATA_WIDTH'(i));
        end

        send_item(0, 0, 0);
        send_item(0, 1, 0, data); // overflow
        send_item(0, 1, 1, data); // r + w on full
        send_item(0, 1, 0, data);

        for (int i = 1; i <= DEPTH; i++) begin
            send_item(0, 0, 1);
        end

        send_item(0, 0, 1); // underflow
        send_item(0, 1, 1, data); // r + w on empty
        send_item(0, 0, 1);

    endtask
endclass
