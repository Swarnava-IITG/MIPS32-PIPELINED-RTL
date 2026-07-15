module tb;

    reg rst, clk;
    integer k;

    mips32 DUT(.rst(rst), .clk(clk));

    initial begin
        clk = 1'b0;
        rst = 1'b1;
        #7 rst = 1'b0;
        #400 $finish;
    end

    always #5 clk = ~clk;

    initial begin
        for(k = 0; k < 1024; k = k + 1) begin
            DUT.if_s.ins_mem.instruction_bank[k] = 32'd0;
            DUT.mem_s.ram_memory.mem[k] = 32'd0; 
        end
        
        DUT.mem_s.ram_memory.mem[5] = 32'd10;
        DUT.mem_s.ram_memory.mem[6] = 32'd0;

        for(k = 0; k < 32; k = k + 1) begin
            DUT.reg_bank.reg_bank[k] = 32'd0;
        end

        // ADDI $1, $0, 1
        DUT.if_s.ins_mem.instruction_bank[0] = 32'b001000_00000_00001_0000000000000001;
        
        // BEQZ $1, 4 (Branch-ALU Hazard Trigger)
        DUT.if_s.ins_mem.instruction_bank[1] = 32'b000100_00001_00000_0000000000000100;
        
        // LW $2, 20($0)
        DUT.if_s.ins_mem.instruction_bank[2] = 32'b100011_00000_00010_0000000000010100;
        
        // ADD $3, $2, $1 (Load-Use Hazard Trigger)
        DUT.if_s.ins_mem.instruction_bank[3] = 32'b000000_00010_00001_00011_00000_100000;
        
        // LW $4, 24($0)
        DUT.if_s.ins_mem.instruction_bank[4] = 32'b100011_00000_00100_0000000000011000;
        
        // NOP (Pushes LW to MEM stage)
        DUT.if_s.ins_mem.instruction_bank[5] = 32'b001000_00000_00000_0000000000000000;
        
        // BEQZ $4, 2 (Branch-Load Hazard Trigger)
        DUT.if_s.ins_mem.instruction_bank[6] = 32'b000100_00100_00000_0000000000000010;
        
        // ADDI $5, $0, 99 (TRAP - should be flushed)
        DUT.if_s.ins_mem.instruction_bank[7] = 32'b001000_00000_00101_0000000001100011;
        
        // J 12 (TRAP - should be skipped)
        DUT.if_s.ins_mem.instruction_bank[8] = 32'b000010_00000000000000000000001100;
        
        // SW $3, 28($0) (Branch Target, writes to RAM[7])
        DUT.if_s.ins_mem.instruction_bank[9] = 32'b101011_00000_00011_0000000000011100;

        // NOP
        DUT.if_s.ins_mem.instruction_bank[10] = 32'b001000_00000_00000_0000000000000000;
    end

    initial begin
        #300; 
        
        $display("R1 (From ADDI, should be 1): %d", DUT.reg_bank.reg_bank[1]);
        $display("R2 (From LW at Byte 20, should be 10): %d", DUT.reg_bank.reg_bank[2]);
        $display("R3 (From ADD Forwarding, should be 11): %d", DUT.reg_bank.reg_bank[3]);
        $display("R4 (From LW at Byte 24, should be 0): %d", DUT.reg_bank.reg_bank[4]);
        $display("R5 (TRAP Register, should be 0): %d", DUT.reg_bank.reg_bank[5]);
        $display("Mem[7] (From SW at Byte 28, should be 11): %d", DUT.mem_s.ram_memory.mem[7]);
    end

    initial begin
        $dumpfile("processor_test.vcd");
        $dumpvars(0, tb);
    end

endmodule