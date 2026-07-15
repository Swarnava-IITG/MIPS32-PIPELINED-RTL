module instruction_memory (
    input [31:0] pc, 
    output[31:0] instruction
);

    reg[31:0] instruction_bank[0:1023];

    assign instruction = instruction_bank[pc[31:2]];
    
endmodule