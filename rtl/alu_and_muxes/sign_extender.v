module sign_extender (
    input [15:0] imm,
    output [31:0] sign_extended_imm
);

    assign sign_extended_imm = {{16{imm[15]}}, imm[15:0]};
    
endmodule