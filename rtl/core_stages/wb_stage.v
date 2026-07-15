module wb_state (
    input [31:0] lmd, aluout,
    input reg_sel,

    output [31:0] reg_wr_data
);

    mux2x1 data_select_mux(.in1(lmd), .in0(aluout), .out(reg_wr_data), .sel(reg_sel));
    
endmodule