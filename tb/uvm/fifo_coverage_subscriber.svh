class fifo_coverage_subscriber #(parameter int DATA_WIDTH = 8)
    extends uvm_subscriber #(fifo_observation #(DATA_WIDTH));

    `uvm_component_param_utils(fifo_coverage_subscriber #(DATA_WIDTH))

    fifo_coverage cov;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        cov = new();
    endfunction
    
    virtual function void write(fifo_observation #(DATA_WIDTH) t);
        cov.cg_fifo.sample(
            t.wr_en,
            t.rd_en, 
            t.full_before, 
            t.empty_before, 
            t.rst
        );
    endfunction

    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info(
            "COVERAGE_SUMMARY",
            $sformatf("FIFO Functional Coverage: %.2f%%",
                cov.cg_fifo.get_inst_coverage()),
            UVM_LOW
        )
        `uvm_info(
            "COVERAGE_SUMMARY",
            $sformatf("Occupancy Requests Coverage: %.2f%%",
                cov.cg_fifo.cross_occupancy_requests.get_inst_coverage()),
            UVM_LOW
        )
        `uvm_info(
            "COVERAGE_SUMMARY",
            $sformatf("Occupancy Transitions Coverage: %.2f%%",
                cov.cg_fifo.cp_occupancy_transitions.get_inst_coverage()),
            UVM_LOW
        )
        `uvm_info(
            "COVERAGE_SUMMARY",
            $sformatf("Reset Requests Coverage: %.2f%%",
                cov.cg_fifo.cp_reset_requests.get_inst_coverage()),
            UVM_LOW
        )
    endfunction
endclass
