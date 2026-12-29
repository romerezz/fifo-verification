class fifo_monitor #(parameter int DATA_WIDTH = 8) 
    extends uvm_monitor;

    `uvm_component_param_utils(fifo_monitor #(DATA_WIDTH))

    virtual fifo_if #(DATA_WIDTH).mon vif;
    uvm_analysis_port #(fifo_observation #(DATA_WIDTH)) analysis_port;
    event observation_published;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        analysis_port = new("analysis_port", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(virtual fifo_if #(DATA_WIDTH).mon)::get(
            this, "", "vif", vif))        
            `uvm_fatal("NOVIF", "Failed to get FIFO monitor virtual interface")
    endfunction

    virtual task run_phase(uvm_phase phase);
        fifo_observation #(DATA_WIDTH) item;

        forever begin 
            @(posedge vif.clk);
            
            item = fifo_observation #(DATA_WIDTH)::type_id::create("item");

            item.rst = vif.rst;
            item.wr_en = vif.wr_en;
            item.rd_en = vif.rd_en;
            item.data_in = vif.data_in;
            item.full_before = vif.full;
            item.empty_before = vif.empty;
            
            @(negedge vif.clk);

            item.full_after = vif.full;
            item.empty_after = vif.empty;
            item.data_out = vif.data_out;
            item.rd_valid = vif.rd_valid;  

            `uvm_info(
                "FIFO_OBSERVATION",
                $sformatf(
                    {"Inputs (pre-update): rst=%0b wr_en=%0b rd_en=%0b data_in=%0h | ",
                    "Outputs (post-update) full=%0b empty=%0b rd_valid=%0b data_out=%0h"},
                    item.rst, item.wr_en, item.rd_en, item.data_in,
                    item.full_after, item.empty_after, item.rd_valid, item.data_out
                ),
                UVM_HIGH
            )
            analysis_port.write(item);
            -> observation_published;
        end
    endtask

endclass
