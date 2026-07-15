module mux2x1 (
    input [31:0] in1,in0,
    output [31:0] out,
    input sel
);

    assign out = sel?in1:in0;
    
endmodule