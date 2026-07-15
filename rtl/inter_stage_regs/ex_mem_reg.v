module ex_mem_reg (
    input [31:0] b_in, aluout_in,
    input mem_rd_in, mem_wr_in, reg_wr_in, reg_sel_in,
    input [4:0] reg_wr_addr_in,

    output reg [31:0] b_out, aluout_out,
    output reg mem_rd_out, mem_wr_out, reg_wr_out, reg_sel_out,
    output reg [4:0] reg_wr_addr_out,

    input rst,clk
);

    always @(posedge clk) begin
        if(rst) begin
            b_out <= 32'd0;
            aluout_out <= 32'd0;

            mem_rd_out <= 1'b0;
            mem_wr_out <= 1'b0;
            reg_wr_out <= 1'b0;
            reg_sel_out <= 1'b0;

            reg_wr_addr_out <= 5'd0;
        end
        else begin
            b_out <= b_in;
            aluout_out <= aluout_in;

            mem_rd_out <= mem_rd_in;
            mem_wr_out <= mem_wr_in;
            reg_wr_out <= reg_wr_in;
            reg_sel_out <= reg_sel_in;

            reg_wr_addr_out <= reg_wr_addr_in;
        end
    end
    
endmodule