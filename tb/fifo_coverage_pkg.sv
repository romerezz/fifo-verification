package fifo_coverage_pkg;
    timeunit 1ns;
    timeprecision 1ps;
    
    class fifo_coverage;

        covergroup cg_fifo with function sample(
            bit wr_en, bit rd_en, bit full, bit empty, bit rst);
            cp_wr: coverpoint wr_en iff (!rst) {
                option.weight = 0;
            }
            cp_rd: coverpoint rd_en iff (!rst) {
                option.weight = 0;
            }
            cp_occupancy: coverpoint {full, empty} iff (!rst) {
                option.weight = 0;
                bins empty = {2'b01};
                bins full = {2'b10};
                bins partial = {2'b00};
            }

            cross_occupancy_requests: cross cp_wr, cp_rd, cp_occupancy;

            cp_occupancy_transitions: coverpoint {rst, full, empty} {
                bins leaves_empty = (3'b001 => 3'b000, 3'b100);
                bins becomes_empty = (3'b000 => 3'b001, 3'b101);
                bins becomes_full = (3'b000 => 3'b010, 3'b110);
                bins leaves_full = (3'b010 => 3'b000, 3'b100);
            }

            cp_reset_requests: coverpoint {wr_en, rd_en} iff (rst);

        endgroup
        
        function new();
            cg_fifo = new();
        endfunction

    endclass

endpackage
