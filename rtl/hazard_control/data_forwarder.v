module data_forwarder (
    input [4:0] rs, rt,
    input mem_reg_wr, wb_reg_wr,
    input [4:0] mem_reg_wr_addr, wb_reg_wr_addr,

    output reg [1:0] sel1, sel2
);

    always @(*) begin
        if(mem_reg_wr && (mem_reg_wr_addr == rs) && (rs != 5'd0)) sel1 = 2'b01;
        else if(wb_reg_wr && (wb_reg_wr_addr == rs) && (rs != 5'd0)) sel1 = 2'b10;
        else sel1 = 2'b00;
    end

    always @(*) begin
        if(mem_reg_wr && (mem_reg_wr_addr == rt) && (rt != 5'd0)) sel2 = 2'b01;
        else if(wb_reg_wr && (wb_reg_wr_addr == rt) && (rt != 5'd0)) sel2 = 2'b10;
        else sel2 = 2'b00;
    end
    
endmodule