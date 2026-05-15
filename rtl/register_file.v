module register_file (

    input clk,
    input rst,

    input we,

    input [2:0] read_reg1,
    input [2:0] read_reg2,
    input [2:0] write_reg,

    input [31:0] write_data,

    output [31:0] read_data1,
    output [31:0] read_data2

);

reg [31:0] registers [7:0];

integer i;

always @(posedge clk or posedge rst) begin

    if(rst) begin

        for(i = 0; i < 8; i = i + 1)
            registers[i] <= 32'd0;

    end

    else if(we) begin

        registers[write_reg] <= write_data;

    end

end

assign read_data1 = registers[read_reg1];
assign read_data2 = registers[read_reg2];

endmodule