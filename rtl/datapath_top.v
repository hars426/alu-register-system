module datapath_top (
    input clk,
    input rst,
    input we,

    input [2:0] read_reg1,
    input [2:0] read_reg2,
    input [2:0] write_reg,
    input [31:0] write_data,

    input [3:0] ALU_Sel,

    output [31:0] ALU_Out,
    output Carry,
    output Overflow,
    output Negative,
    output Zero
);

wire [31:0] read_data1;
wire [31:0] read_data2;

register_file rf (
    .clk(clk),
    .rst(rst),
    .we(we),
    .read_reg1(read_reg1),
    .read_reg2(read_reg2),
    .write_reg(write_reg),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

alu #(.WIDTH(32)) alu_unit (
    .A(read_data1),
    .B(read_data2),
    .ALU_Sel(ALU_Sel),
    .ALU_Out(ALU_Out),
    .Carry(Carry),
    .Overflow(Overflow),
    .Negative(Negative),
    .Zero(Zero)
);


endmodule