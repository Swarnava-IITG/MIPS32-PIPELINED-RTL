module mem_wb_reg (
    input [31:0] lmd_in, aluout_in,
    input reg_wr_in, reg_sel_in,
    input [4:0] reg_wr_addr_in,

    output reg [31:0] lmd_out, aluout_out,
    output reg reg_wr_out, reg_sel_out,
    output reg [4:0] reg_wr_addr_out,

    input rst,clk
);

    always @(posedge clk) begin
        if(rst) begin
            lmd_out <= 32'd0;
            aluout_out <= 32'd0;

            reg_wr_out <= 1'b0;
            reg_sel_out <= 1'b0;

            reg_wr_addr_out <= 5'd0;
        end
        else begin
            lmd_out <= lmd_in;
            aluout_out <= aluout_in;

            reg_wr_out <= reg_wr_in;
            reg_sel_out <= reg_sel_in;

            reg_wr_addr_out <= reg_wr_addr_in;
        end
    end
    
endmodule