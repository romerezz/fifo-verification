class fifo_base_test #(parameter int DATA_WIDTH = 8)
    extends uvm_test;

    `uvm_component_param_utils(fifo_base_test #(DATA_WIDTH))

    fifo_env #(DATA_WIDTH) env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = fifo_env #(DATA_WIDTH)::type_id::create("env", this);
    endfunction
endclass
