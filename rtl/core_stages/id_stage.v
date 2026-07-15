module id_stage (
    input [31:0] ir,

    output [31:0] imm,
    output [4:0] rs, rt,
    output reg [3:0] alu_op,
    output reg alu_src2, mem_rd, mem_wr, reg_wr, reg_sel, beqz, bneqz, jump,
    output [25:0] jump_target,
    output reg [4:0] reg_wr_addr
);

    parameter R_TYPE = 6'b000000;

    parameter ADD = 6'b100000,
              SUB = 6'b100010,
              MUL = 6'b011000,
              DIV = 6'b011010,
              AND = 6'b100100,
              OR = 6'b100101,
              XOR = 6'b100110,
              SLT = 6'b101010;

    parameter LW = 6'b100011,
              SW = 6'b101011,
              ADDI = 6'b001000,
              SLTI = 6'b001010,
              BEQZ = 6'b000100,
              BNEQZ = 6'b000101;
            
    parameter J = 6'b000010;

    wire [15:0] intermediate_imm;
    wire [5:0] opcode ,funct;
    wire [4:0] rd;

    assign rs = ir[25:21];
    assign rt = ir[20:16];
    assign rd = ir[15:11];

    assign opcode = ir[31:26];
    assign funct = ir[5:0];
    assign intermediate_imm = ir[15:0];

    assign jump_target = ir[25:0];

    sign_extender sg_ext(.imm(intermediate_imm), .sign_extended_imm(imm));

    always @(*) begin
        alu_src2 = 1'b1;
        mem_rd = 1'b0;
        mem_wr = 1'b0;
        reg_wr = 1'b0;
        reg_sel = 1'b0;
        beqz = 1'b0;
        bneqz = 1'b0;
        jump = 1'b0;
        reg_wr_addr = rt;

        case (opcode)
            R_TYPE: begin
                alu_src2 = 1'b0;
                reg_wr = 1'b1;
                reg_wr_addr = rd;
            end

            J: begin
                jump = 1'b1;
            end

            LW: begin
                mem_rd = 1'b1;
                reg_wr = 1'b1;
                reg_sel = 1'b1;
            end

            SW: begin
                mem_wr = 1'b1;
            end

            ADDI: begin
                reg_wr = 1'b1;
            end

            SLTI: begin
                reg_wr = 1'b1;
            end

            BEQZ: begin
                beqz = 1'b1;
            end

            BNEQZ: begin
                bneqz = 1'b1;
            end

            default: begin
                alu_src2 = 1'b1;
                mem_rd = 1'b0;
                mem_wr = 1'b0;
                reg_wr = 1'b0;
                reg_sel = 1'b0;
                beqz = 1'b0;
                bneqz = 1'b0;
                jump = 1'b0;
                reg_wr_addr = rt;
            end
        endcase
    end

    always @(*) begin
        alu_op = 4'b0000;

        case (opcode)
            R_TYPE: begin
                case (funct)
                    ADD: alu_op = 4'b0000;

                    SUB: alu_op = 4'b0001;

                    MUL: alu_op = 4'b0010;

                    DIV: alu_op = 4'b0011;

                    AND: alu_op = 4'b0100;

                    OR: alu_op = 4'b0101;

                    XOR: alu_op = 4'b0110;

                    SLT: alu_op = 4'b0111;

                    default: alu_op = 4'b0000;
                endcase
            end

            J: alu_op = 4'b0000;

            LW: alu_op = 4'b0000;

            SW: alu_op = 4'b0000;

            ADDI: alu_op = 4'b0000;

            SLTI: alu_op = 4'b0111;

            BEQZ: alu_op = 4'b0000;

            BNEQZ: alu_op = 4'b0000;
            
            default: alu_op = 4'b0000;
        endcase
    end

endmodule