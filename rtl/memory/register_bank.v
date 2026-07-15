module register_bank(rd_addr_1, data_1, rd_addr_2, data_2, write, w_addr, w_data, clk);
    input [4:0] rd_addr_1,rd_addr_2,w_addr;
    input [31:0] w_data;
    input write,clk;

    output [31:0] data_1,data_2;

    reg [31:0] reg_bank [0:31];

    always @(posedge clk) begin
        if(write && w_addr != 5'd0) reg_bank[w_addr] <= w_data;
    end

    assign data_1 = (rd_addr_1 == 5'd0) ? 32'd0 : (write && (rd_addr_1 == w_addr))? w_data : reg_bank[rd_addr_1];

    assign data_2 = (rd_addr_2 == 5'd0) ? 32'd0 : (write && (rd_addr_2 == w_addr))? w_data : reg_bank[rd_addr_2];

endmodule