module ram (
    input [31:0] addr, wr_data,
    input rd, wr,

    output [31:0] data_out,

    input clk
);

    reg [31:0] mem[0:1023];

    assign data_out = rd? mem[addr[31:2]] : 32'd0;

    always @(posedge clk) begin
        if(wr) mem[addr[31:2]] <= wr_data;
    end

endmodule