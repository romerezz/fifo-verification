class fifo_random_test extends fifo_base_test #(FIFO_DATA_WIDTH, FIFO_DEPTH);

    localparam int DATA_WIDTH = FIFO_DATA_WIDTH;

    `uvm_component_utils(fifo_random_test)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        fifo_random_seq #(DATA_WIDTH) rand_seq;

        phase.raise_objection(this);

        rand_seq = fifo_random_seq #(DATA_WIDTH)::type_id::create("rand_seq", this);
        rand_seq.start(env.agent.sqr);

        @(env.agent.mon.observation_published);

        phase.drop_objection(this);
    endtask

endclass
