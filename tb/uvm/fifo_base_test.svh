class fifo_base_test #(
    parameter int DATA_WIDTH = 8,
    parameter int DEPTH = 16
    ) extends uvm_test;

    `uvm_component_param_utils(fifo_base_test #(DATA_WIDTH, DEPTH))

    fifo_env #(DATA_WIDTH, DEPTH) env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = fifo_env #(DATA_WIDTH, DEPTH)::type_id::create("env", this);
    endfunction
endclass
