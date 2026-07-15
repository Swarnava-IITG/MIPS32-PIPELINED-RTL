module alu (
    input [31:0] din1, din2,
    input[3:0] alu_op,
    output reg [31:0] aluout
);

    parameter ADD = 4'b0000,
              SUB = 4'b0001,
              MUL = 4'b0010,
              DIV = 4'b0011,
              AND = 4'b0100,
              OR = 4'b0101,
              XOR = 4'b0110,
              SLT = 4'b0111;

    always @(*) begin
        case (alu_op)
            ADD: aluout = din1 + din2;

            SUB: aluout = din1 - din2;

            MUL: aluout = din1 * din2;

            DIV: aluout = din1 / din2;

            AND: aluout = din1 & din2;
            
            OR: aluout = din1 | din2;
            
            XOR: aluout = din1 ^ din2;

            SLT: aluout = (din1 < din2)? 32'd1: 32'd0;

            default: aluout = din1 + din2;
        endcase
    end
    
endmodule