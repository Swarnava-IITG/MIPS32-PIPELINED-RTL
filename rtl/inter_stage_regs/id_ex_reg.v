module id_ex_reg (
    input [31:0] a_in, b_in, imm_in,
    input [4:0] rs_in, rt_in,
    input [3:0] alu_op_in,
    input alu_src2_in, mem_rd_in, mem_wr_in, reg_wr_in, reg_sel_in,
    input [4:0] reg_wr_addr_in,

    output reg [31:0] a_out, b_out, imm_out,
    output reg [4:0] rs_out, rt_out,
    output reg [3:0] alu_op_out,
    output reg alu_src2_out, mem_rd_out, mem_wr_out, reg_wr_out, reg_sel_out,
    output reg [4:0] reg_wr_addr_out,

    input rst, flush, clk
);

    always @(posedge clk) begin
        if(rst || flush) begin
            a_out <= 32'd0;
            b_out <= 32'd0;
            imm_out <= 32'd0;

            rs_out <= 5'd0;
            rt_out <= 5'd0;

            alu_op_out <= 4'b0000;

            alu_src2_out <= 1'b0;
            mem_rd_out <= 1'b0;
            mem_wr_out <= 1'b0;
            reg_wr_out <= 1'b0;
            reg_sel_out <= 1'b0;

            reg_wr_addr_out <= 5'd0;
        end
        else begin
            a_out <= a_in;
            b_out <= b_in;
            imm_out <= imm_in;

            rs_out <= rs_in;
            rt_out <= rt_in;

            alu_op_out <= alu_op_in;

            alu_src2_out <= alu_src2_in;
            mem_rd_out <= mem_rd_in;
            mem_wr_out <= mem_wr_in;
            reg_wr_out <= reg_wr_in;
            reg_sel_out <= reg_sel_in;

            reg_wr_addr_out <= reg_wr_addr_in;
        end
    end
    
endmodule