module tb;

    reg rst,clk;
    integer k;

    mips32 DUT(.rst(rst), .clk(clk));

    initial begin
        clk = 1'b0;
        rst= 1'b1;
        #7 rst = 1'b0;
        #1000 $finish;
    end

    always #5 clk = ~clk;

    initial begin

        for(k=0; k<1024; k=k+1) begin
            DUT.if_s.ins_mem.instruction_bank[k] = 32'd0;
            DUT.mem_s.ram_memory.mem[k] = k;
        end

        for(k=0; k<32; k=k+1) begin
            DUT.reg_bank.reg_bank[k] = 32'd0;
        end

        DUT.if_s.ins_mem.instruction_bank[0] = 32'b001000_00000_00001_0000000000000000; // ADDI $1, $0, 0
        DUT.if_s.ins_mem.instruction_bank[1] = 32'b001000_00000_00010_0000000000000001; // ADDI $2, $0, 1

        // loop: 
        DUT.if_s.ins_mem.instruction_bank[2] = 32'b000000_00001_00010_00010_00000_100000; // ADD $2, $1, $2
        DUT.if_s.ins_mem.instruction_bank[3] = 32'b000000_00010_00001_00001_00000_100010; // SUB $1, $2, $1

        DUT.if_s.ins_mem.instruction_bank[4] = 32'b000010_00000000000000000000000010; // J loop
    end

    initial begin
        #77 $display("%d", DUT.reg_bank.reg_bank[1]);

        for(k=0; k<32; k=k+1) begin
            #40 $display("%d", DUT.reg_bank.reg_bank[1]);
        end

    end

    initial begin
        $dumpfile("processor_test.vcd");
        $dumpvars(0, tb);
    end

endmodule