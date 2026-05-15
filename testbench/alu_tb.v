`timescale 1ns/1ps

module alu_tb;

reg [31:0] A;
reg [31:0] B;
reg [3:0] ALU_Sel;

wire [31:0] ALU_Out;
wire Zero;
wire Carry;
wire Overflow;
wire Negative;

alu #(.WIDTH(32)) uut (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .ALU_Out(ALU_Out),
    .Carry(Carry),
    .Overflow(Overflow),
    .Negative(Negative),
    .Zero(Zero)
);


initial begin
    $dumpfile("waveforms/alu.vcd");
    $dumpvars(0, alu_tb);

    A = 10; B = 5;  ALU_Sel = 4'b0000; #10;
    A = 20; B = 8;  ALU_Sel = 4'b0001; #10;
    A = 15; B = 7;  ALU_Sel = 4'b0010; #10;
    A = 10; B = 4;  ALU_Sel = 4'b0011; #10;
    A = 12; B = 10; ALU_Sel = 4'b0100; #10;
    A = 3;  B = 0;  ALU_Sel = 4'b0101; #10;
    A = 16; B = 0;  ALU_Sel = 4'b0110; #10;
    A = 5;  B = 10; ALU_Sel = 4'b0111; #10;

    $finish;
end

endmodule