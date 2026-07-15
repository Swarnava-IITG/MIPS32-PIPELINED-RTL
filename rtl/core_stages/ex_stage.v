module ex_stage (
    input [31:0] forwarded_a, forwarded_b, imm,
    input  alu_src2,
    input [3:0] alu_op,

    output [31:0] aluout
);
    
    wire [31:0] data2;

    mux2x1 mux(.in1(imm), .in0(forwarded_b), .out(data2), .sel(alu_src2));

    alu a_unit(.din1(forwarded_a), .din2(data2), .alu_op(alu_op), .aluout(aluout));

endmodule