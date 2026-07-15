module mux3x1 (
    input [31:0] in2,in1,in0,
    output reg [31:0] out,
    input [1:0] sel
);

    always @(*) begin
        case (sel)
            2'b00: out = in0;
            2'b01: out = in1;
            2'b10: out = in2;
            2'b11: out = in0;
            default: out = in0; 
        endcase
    end
    
endmodule