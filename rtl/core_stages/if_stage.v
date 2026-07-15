module if_stage (
    output [31:0] npc, ir,
    input [31:0] id_target_pc,
    input id_branch_taken, rst, pc_load, clk
);

    reg [31:0] pc;
    wire [31:0] pc_incremented;

    assign pc_incremented = pc + 32'd4;

    mux2x1 mux(.in1(id_target_pc), .in0(pc_incremented), .out(npc), .sel(id_branch_taken));

    instruction_memory ins_mem ( .pc(pc) , .instruction(ir));

    always @(posedge clk) begin
        if(rst) pc <= 32'd0;
        else if(pc_load) pc <= npc;
    end

endmodule