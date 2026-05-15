`timescale 1ns/1ps

module register_file_tb;

reg clk;
reg rst;
reg we;

reg [2:0] read_reg1;
reg [2:0] read_reg2;
reg [2:0] write_reg;

reg [31:0] write_data;

wire [31:0] read_data1;
wire [31:0] read_data2;

register_file uut (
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

always #5 clk = ~clk;

initial begin

    $dumpfile("waveforms/register_file.vcd");
    $dumpvars(0, register_file_tb);

    clk = 0;
    rst = 1;
    we = 0;

    #10;
    rst = 0;

    // Write 25 to R1
    we = 1;
    write_reg = 3'd1;
    write_data = 32'd25;
    #10;

    // Write 40 to R2
    write_reg = 3'd2;
    write_data = 32'd40;
    #10;

    // Read R1 and R2
    we = 0;
    read_reg1 = 3'd1;
    read_reg2 = 3'd2;
    #10;

    // Write 100 to R5
    we = 1;
    write_reg = 3'd5;
    write_data = 32'd100;
    #10;

    // Read R5 and R1
    we = 0;
    read_reg1 = 3'd5;
    read_reg2 = 3'd1;
    #10;

    $finish;

end

endmodule