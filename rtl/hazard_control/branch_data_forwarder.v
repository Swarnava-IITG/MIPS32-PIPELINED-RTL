module branch_data_forwarder (
    input [4:0] rs,
    input mem_reg_wr, wb_reg_wr,
    input [4:0] mem_reg_wr_addr, wb_reg_wr_addr,

    output reg [1:0] sel
);

    always @(*) begin
        if(mem_reg_wr && (mem_reg_wr_addr == rs) && (rs != 5'd0)) sel = 2'b01;
        else if(wb_reg_wr && (wb_reg_wr_addr == rs) && (rs != 5'd0)) sel = 2'b10;
        else sel = 2'b00;
    end
    
endmodule