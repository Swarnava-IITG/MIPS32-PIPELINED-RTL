module mem_stage (
    input [31:0] b, aluout,
    input mem_rd, mem_wr, clk,

    output [31:0] lmd
);

    ram ram_memory(.addr(aluout), .wr_data(b), .rd(mem_rd), .wr(mem_wr), .data_out(lmd), .clk(clk));
    
endmodule