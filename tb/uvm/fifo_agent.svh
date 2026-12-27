class fifo_agent #(parameter int DATA_WIDTH = 8) 
    extends uvm_agent;

    `uvm_component_param_utils(fifo_agent #(DATA_WIDTH))

    fifo_driver #(DATA_WIDTH) drv;
    fifo_monitor #(DATA_WIDTH) mon;
    uvm_sequencer #(fifo_item #(DATA_WIDTH)) sqr;
    uvm_analysis_port #(fifo_observation #(DATA_WIDTH)) analysis_port;

    function new (string name, uvm_component parent);
        super.new(name, parent);
        analysis_port = new("analysis_port", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        mon = fifo_monitor #(DATA_WIDTH)::type_id::create("monitor", this);

        if (get_is_active() == UVM_ACTIVE) begin
            sqr = uvm_sequencer #(fifo_item #(DATA_WIDTH))::type_id::create("sequencer", this);
            drv = fifo_driver #(DATA_WIDTH)::type_id::create("driver", this);
        end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        mon.analysis_port.connect(analysis_port);

        if (get_is_active() == UVM_ACTIVE) begin
            drv.seq_item_port.connect(sqr.seq_item_export);
        end
    endfunction
endclass
