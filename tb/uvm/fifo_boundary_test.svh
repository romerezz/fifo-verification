class fifo_boundary_test extends fifo_base_test #(FIFO_DATA_WIDTH, FIFO_DEPTH);

    localparam int DATA_WIDTH = FIFO_DATA_WIDTH;
    localparam int DEPTH = FIFO_DEPTH;

    `uvm_component_utils(fifo_boundary_test)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        fifo_boundary_seq #(DATA_WIDTH, DEPTH) bound_seq;

        phase.raise_objection(this);

        bound_seq = fifo_boundary_seq #(DATA_WIDTH, DEPTH)::type_id::create(
            "bound_seq", this);
        bound_seq.start(env.agent.sqr);

        @(env.agent.mon.observation_published);

        phase.drop_objection(this);
    endtask

endclass
