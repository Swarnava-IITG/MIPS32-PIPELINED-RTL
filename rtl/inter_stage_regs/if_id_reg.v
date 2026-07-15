module if_id_reg (
    input [31:0] npc_in, ir_in, 
    output reg [31:0] npc_out, ir_out, 
    input rst, stall, flush, clk
);

    always @(posedge clk) begin
        if(rst || (flush & ~stall)) begin
            npc_out <= 32'd0;
            ir_out <= 32'd0;
        end
        else if(!stall) begin
            npc_out <= npc_in;
            ir_out <= ir_in;
        end
    end
endmodule