class fifo_env #(
    parameter int DATA_WIDTH = 8,
    parameter int DEPTH = 16
    ) extends uvm_env;

    `uvm_component_param_utils(fifo_env #(DATA_WIDTH, DEPTH))

    fifo_agent #(DATA_WIDTH) agent;
    fifo_scoreboard #(DATA_WIDTH, DEPTH) scoreboard;
    fifo_coverage_subscriber #(DATA_WIDTH) coverage_subscriber;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = fifo_agent #(DATA_WIDTH)::type_id::create("agent", this);
        scoreboard = fifo_scoreboard #(DATA_WIDTH, DEPTH)::type_id::create("scoreboard", this);
        coverage_subscriber = fifo_coverage_subscriber #(DATA_WIDTH)::type_id::create(
           "subscriber", this
        );
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.analysis_port.connect(scoreboard.analysis_imp);
        agent.analysis_port.connect(coverage_subscriber.analysis_export);
    endfunction
endclass
