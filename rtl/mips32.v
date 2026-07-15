module mips32 (
    input rst, clk
);

    wire pc_load, if_id_reg_stall, id_ex_reg_flush;

    wire [31:0] if_npc, if_ir;

    wire [31:0] id_npc, id_ir, id_target_pc;
    wire[31:0] id_a, id_forwarded_a, id_b, id_imm;
    wire [4:0] id_rs, id_rt;
    wire[3:0] id_alu_op;
    wire id_alu_src2, id_mem_rd, id_mem_wr, id_reg_wr, id_reg_sel, id_beqz, id_bneqz, id_jump, id_branch_taken, id_isbranch;
    wire [1:0] id_sel;
    assign id_isbranch = id_beqz | id_bneqz;
    wire [4:0] id_reg_wr_addr;
    wire [25:0] id_jump_target;

    wire [31:0] ex_npc, ex_a, ex_b, ex_imm, ex_forwarded_a, ex_forwarded_b, ex_aluout;
    wire [4:0] ex_rs, ex_rt;
    wire[3:0] ex_alu_op;
    wire ex_alu_src2, ex_mem_rd, ex_mem_wr, ex_reg_wr, ex_reg_sel;
    wire [4:0] ex_reg_wr_addr;
    wire [1:0] ex_sel1, ex_sel2;

    wire[31:0] mem_b, mem_aluout, mem_lmd;
    wire mem_mem_rd, mem_mem_wr, mem_reg_wr, mem_reg_sel;
    wire [4:0] mem_reg_wr_addr;

    wire [31:0] wb_aluout, wb_lmd;
    wire wb_reg_wr, wb_reg_sel;
    wire [4:0] wb_reg_wr_addr;
    wire[31:0] wb_reg_wr_data;


    if_stage if_s(.npc(if_npc), .ir(if_ir), .id_target_pc(id_target_pc), .id_branch_taken(id_branch_taken), .rst(rst), .pc_load(pc_load), .clk(clk));
    if_id_reg fd_reg(.npc_in(if_npc), .ir_in(if_ir), .npc_out(id_npc), .ir_out(id_ir), .rst(rst), .stall(if_id_reg_stall), .flush(id_branch_taken), .clk(clk));


    id_stage id_s(.ir(id_ir), .imm(id_imm), .rs(id_rs), .rt(id_rt), .alu_op(id_alu_op), .alu_src2(id_alu_src2),
                  .mem_rd(id_mem_rd), .mem_wr(id_mem_wr), .reg_wr(id_reg_wr), .reg_sel(id_reg_sel), .beqz(id_beqz), .bneqz(id_bneqz),
                  .jump(id_jump), .jump_target(id_jump_target), .reg_wr_addr(id_reg_wr_addr));

    register_bank reg_bank(.rd_addr_1(id_rs), .data_1(id_a), .rd_addr_2(id_rt), .data_2(id_b), .write(wb_reg_wr),
                           .w_addr(wb_reg_wr_addr), .w_data(wb_reg_wr_data), .clk(clk));

    early_branch_resoluter ebr(.beqz(id_beqz), .bneqz(id_bneqz), .jump(id_jump), .a(id_forwarded_a), .pc(id_npc), .imm(id_imm),
                               .jump_target(id_jump_target), .target_pc(id_target_pc), .branch_taken(id_branch_taken));

    branch_data_forwarder branch_forwarding(.rs(id_rs), .mem_reg_wr(mem_reg_wr), .wb_reg_wr(wb_reg_wr),
                              .mem_reg_wr_addr(mem_reg_wr_addr), .wb_reg_wr_addr(wb_reg_wr_addr), .sel(id_sel));

    mux3x1 mux_forward_branch_data(.in2(wb_reg_wr_data), .in1(mem_aluout), .in0(id_a), .out(id_forwarded_a), .sel(id_sel));

    hazard_detection_unit hdu(.ex_mem_rd(ex_mem_rd), .mem_mem_rd(mem_mem_rd), .id_isbranch(id_isbranch), .ex_reg_wr(ex_reg_wr),
                              .ex_reg_wr_addr(ex_reg_wr_addr), .mem_reg_wr_addr(mem_reg_wr_addr), .id_rs(id_rs), .id_rt(id_rt),
                              .pc_load(pc_load), .if_id_reg_stall(if_id_reg_stall), .id_ex_reg_flush(id_ex_reg_flush));

    id_ex_reg de_reg(.a_in(id_a), .b_in(id_b), .imm_in(id_imm), .rs_in(id_rs), .rt_in(id_rt), .alu_op_in(id_alu_op),
                     .alu_src2_in(id_alu_src2), .mem_rd_in(id_mem_rd), .mem_wr_in(id_mem_wr), .reg_wr_in(id_reg_wr),
                     .reg_sel_in(id_reg_sel), .reg_wr_addr_in(id_reg_wr_addr),
                     .a_out(ex_a), .b_out(ex_b), .imm_out(ex_imm), .rs_out(ex_rs), .rt_out(ex_rt), .alu_op_out(ex_alu_op),
                     .alu_src2_out(ex_alu_src2), .mem_rd_out(ex_mem_rd), .mem_wr_out(ex_mem_wr), .reg_wr_out(ex_reg_wr),
                     .reg_sel_out(ex_reg_sel), .reg_wr_addr_out(ex_reg_wr_addr),
                     .rst(rst), .flush(id_ex_reg_flush), .clk(clk));

    data_forwarder forwarding(.rs(ex_rs), .rt(ex_rt), .mem_reg_wr(mem_reg_wr), .wb_reg_wr(wb_reg_wr),
                              .mem_reg_wr_addr(mem_reg_wr_addr), .wb_reg_wr_addr(wb_reg_wr_addr), .sel1(ex_sel1), .sel2(ex_sel2));

    mux3x1 mux_forward_a(.in2(wb_reg_wr_data), .in1(mem_aluout), .in0(ex_a), .out(ex_forwarded_a), .sel(ex_sel1));
    mux3x1 mux_forward_b(.in2(wb_reg_wr_data), .in1(mem_aluout), .in0(ex_b), .out(ex_forwarded_b), .sel(ex_sel2));

    ex_stage ex_s(.forwarded_a(ex_forwarded_a), .forwarded_b(ex_forwarded_b), .imm(ex_imm),
                  .alu_src2(ex_alu_src2), .alu_op(ex_alu_op), .aluout(ex_aluout));

    ex_mem_reg em_reg(.b_in(ex_forwarded_b), .aluout_in(ex_aluout), .mem_rd_in(ex_mem_rd), .mem_wr_in(ex_mem_wr), .reg_wr_in(ex_reg_wr), .reg_sel_in(ex_reg_sel),
                      .reg_wr_addr_in(ex_reg_wr_addr), .b_out(mem_b), .aluout_out(mem_aluout), .mem_rd_out(mem_mem_rd), .mem_wr_out(mem_mem_wr), .reg_wr_out(mem_reg_wr),
                      .reg_sel_out(mem_reg_sel), .reg_wr_addr_out(mem_reg_wr_addr), .rst(rst), .clk(clk));

    mem_stage mem_s(.b(mem_b), .aluout(mem_aluout), .mem_rd(mem_mem_rd), .mem_wr(mem_mem_wr), .clk(clk), .lmd(mem_lmd));

    mem_wb_reg mw_reg(.lmd_in(mem_lmd), .aluout_in(mem_aluout), .reg_wr_in(mem_reg_wr), .reg_sel_in(mem_reg_sel), .reg_wr_addr_in(mem_reg_wr_addr),
                      .lmd_out(wb_lmd), .aluout_out(wb_aluout), .reg_wr_out(wb_reg_wr), .reg_sel_out(wb_reg_sel), .reg_wr_addr_out(wb_reg_wr_addr), .rst(rst), .clk(clk));

    wb_state wb_s(.lmd(wb_lmd), .aluout(wb_aluout), .reg_sel(wb_reg_sel), .reg_wr_data(wb_reg_wr_data));

endmodule