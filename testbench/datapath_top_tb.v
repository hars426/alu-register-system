`timescale 1ns/1ps

module datapath_top_tb;

reg clk, rst, we;
reg [2:0] read_reg1, read_reg2, write_reg;
reg [31:0] write_data;
reg [3:0] ALU_Sel;

wire [31:0] ALU_Out;
wire Zero;
wire Carry;
wire Overflow;
wire Negative;

datapath_top uut (
    .clk(clk),
    .rst(rst),
    .we(we),
    .read_reg1(read_reg1),
    .read_reg2(read_reg2),
    .write_reg(write_reg),
    .write_data(write_data),
    .ALU_Sel(ALU_Sel),
    .ALU_Out(ALU_Out),
    .Carry(Carry),
    .Overflow(Overflow),
    .Negative(Negative),
    .Zero(Zero)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("waveforms/datapath_top.vcd");
    $dumpvars(0, datapath_top_tb);

    clk = 0; rst = 1; we = 0;
    read_reg1 = 0; read_reg2 = 0; write_reg = 0;
    write_data = 0; ALU_Sel = 0;

    #10; rst = 0;

    we = 1; write_reg = 3'd1; write_data = 32'd10; #10;
    write_reg = 3'd2; write_data = 32'd5; #10;

    we = 0; read_reg1 = 3'd1; read_reg2 = 3'd2;

    ALU_Sel = 4'b0000; #10; // ADD: 10 + 5 = 15
    ALU_Sel = 4'b0001; #10; // SUB: 10 - 5 = 5
    ALU_Sel = 4'b0010; #10; // AND
    ALU_Sel = 4'b0011; #10; // OR
    ALU_Sel = 4'b0100; #10; // XOR

    $finish;
end

endmodule