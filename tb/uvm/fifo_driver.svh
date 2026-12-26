class fifo_driver #(parameter int DATA_WIDTH = 8) 
    extends uvm_driver #(fifo_item #(DATA_WIDTH));

    `uvm_component_param_utils(fifo_driver #(DATA_WIDTH))

    virtual fifo_if #(DATA_WIDTH).drv vif;

    function new(string name = "fifo_driver", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if(!uvm_config_db #(virtual fifo_if #(DATA_WIDTH).drv)::get(
            this, "", "vif", vif))        
            `uvm_fatal("NOVIF", "Failed to get FIFO driver virtual interface")
    endfunction

    virtual task run_phase(uvm_phase phase);
        forever begin
            @(negedge vif.clk);

            seq_item_port.try_next_item(req);

            if(req == null) begin
                vif.rst     <= 1'b0;
                vif.wr_en   <= 1'b0;
                vif.rd_en   <= 1'b0;
                vif.data_in <= '0;
            end else begin
                vif.rst     <= req.rst;
                vif.wr_en   <= req.wr_en;
                vif.rd_en   <= req.rd_en;
                vif.data_in <= req.data_in;
            end

            @(posedge vif.clk);

            if(req != null) begin
                seq_item_port.item_done();
            end
        end
    endtask

endclass
