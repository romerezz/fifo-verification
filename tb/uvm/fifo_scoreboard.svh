class fifo_scoreboard 
    #(parameter int DATA_WIDTH = 8, parameter int DEPTH = 16)
    extends uvm_scoreboard;

    `uvm_component_param_utils(fifo_scoreboard #(DATA_WIDTH, DEPTH))

    uvm_analysis_imp #(
        fifo_observation #(DATA_WIDTH),
        fifo_scoreboard #(DATA_WIDTH, DEPTH)
    ) analysis_imp;

    bit [DATA_WIDTH-1:0] model_queue[$];
    bit [DATA_WIDTH-1:0] expected_data_out;
    bit expected_rd_valid;

    int unsigned num_observations = 0;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        analysis_imp = new("analysis_imp", this);
    endfunction

    function void predict(
        bit rst,
        bit wr_en,
        bit rd_en,
        bit [DATA_WIDTH-1:0] data_in
    );
        int occupancy_before = model_queue.size();
        expected_rd_valid = 1'b0;

        if (rst) begin
            model_queue.delete();
            expected_data_out = '0;

        end else begin
            if (wr_en && occupancy_before < DEPTH) begin
                model_queue.push_back(data_in);
            end
            
            if (rd_en && occupancy_before > 0) begin
                expected_data_out = model_queue.pop_front();
                expected_rd_valid = 1'b1;
            end
        end
    endfunction

    function void check_observation(
        fifo_observation #(DATA_WIDTH) item
    );
        bit expected_full = (model_queue.size() == DEPTH);
        bit expected_empty = (model_queue.size() == 0);

        if (item.full_after !== expected_full)
            `uvm_error("FULL_MISMATCH", $sformatf(
                "Full mismatch: expected=%0b, actual=%0b",
                expected_full, item.full_after))
        
        if(item.empty_after !== expected_empty)
            `uvm_error("EMPTY_MISMATCH", $sformatf(
                "Empty mismatch: expected=%0b, actual=%0b",
                expected_empty, item.empty_after))
        
        if(item.data_out !== expected_data_out)
            `uvm_error("DATA_OUT_MISMATCH", $sformatf(
                "Data out mismatch: expected=%0h, actual=%0h",
                expected_data_out, item.data_out))

        if(item.rd_valid !== expected_rd_valid)
            `uvm_error("RD_VALID_MISMATCH", $sformatf(
                "Read valid mismatch: expected=%0b, actual=%0b",
                expected_rd_valid, item.rd_valid))
    endfunction

    function void write(fifo_observation #(DATA_WIDTH) item);
        num_observations += 1;

        predict(
            item.rst,
            item.wr_en,
            item.rd_en,
            item.data_in
        );

        check_observation(item);
    endfunction

    virtual function void check_phase(uvm_phase phase);
        super.check_phase(phase);
        if (num_observations == 0) 
            `uvm_error("NO_OBSERVATIONS", "No observations received")
    endfunction

    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info(
            "SCOREBOARD_SUMMARY",
            $sformatf("Total observations checked: %0d",
                num_observations),
            UVM_LOW
        )
    endfunction
endclass
