module hazard_detection_unit (
    input ex_mem_rd, mem_mem_rd, id_isbranch, ex_reg_wr,
    input [4:0] ex_reg_wr_addr, mem_reg_wr_addr, id_rs, id_rt,

    output reg pc_load, if_id_reg_stall, id_ex_reg_flush
);

    wire load_use_hazard, branch_load_hazard, branch_alu_hazard;

    assign load_use_hazard = ex_mem_rd & (ex_reg_wr_addr == id_rs | ex_reg_wr_addr == id_rt) & (ex_reg_wr_addr != 5'd0);

    assign branch_load_hazard = id_isbranch & mem_mem_rd & (mem_reg_wr_addr == id_rs) & (mem_reg_wr_addr != 5'd0);

    assign branch_alu_hazard = id_isbranch & ex_reg_wr & (ex_reg_wr_addr == id_rs) & (ex_reg_wr_addr != 5'd0);

    always @(*) begin
        if(load_use_hazard || branch_load_hazard || branch_alu_hazard) begin
            pc_load = 1'b0;
            if_id_reg_stall = 1'b1;
            id_ex_reg_flush = 1'b1;
        end
        else begin
            pc_load = 1'b1;
            if_id_reg_stall = 1'b0;
            id_ex_reg_flush = 1'b0;
        end
    end
    
endmodule