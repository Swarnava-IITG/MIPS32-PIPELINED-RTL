module early_branch_resoluter (
    input beqz,bneqz,jump,
    input [31:0] a, pc, imm,
    input [25:0] jump_target,

    output [31:0] target_pc,
    output branch_taken
);

    wire cond;

    assign target_pc = jump? ({pc[31:28], jump_target, 2'b00}) : (pc + (imm<<2));

    assign cond = ~|a;
    assign branch_taken = (beqz & cond) | (bneqz & !cond) | jump;
    
endmodule