module alu #(
    parameter WIDTH = 32
)(
    input  [WIDTH-1:0] A,
    input  [WIDTH-1:0] B,
    input  [3:0] ALU_Sel,

    output reg [WIDTH-1:0] ALU_Out,
    output reg Carry,
    output reg Overflow,
    output Negative,
    output Zero
);

reg [WIDTH:0] temp_result;

always @(*) begin
    Carry = 1'b0;
    Overflow = 1'b0;
    temp_result = {WIDTH+1{1'b0}};

    case(ALU_Sel)

        4'b0000: begin
            temp_result = A + B;
            ALU_Out = temp_result[WIDTH-1:0];
            Carry = temp_result[WIDTH];
            Overflow = (~A[WIDTH-1] & ~B[WIDTH-1] & ALU_Out[WIDTH-1]) |
                       ( A[WIDTH-1] &  B[WIDTH-1] & ~ALU_Out[WIDTH-1]);
        end

        4'b0001: begin
            temp_result = A - B;
            ALU_Out = temp_result[WIDTH-1:0];
            Carry = temp_result[WIDTH];
            Overflow = (~A[WIDTH-1] & B[WIDTH-1] & ALU_Out[WIDTH-1]) |
                       ( A[WIDTH-1] & ~B[WIDTH-1] & ~ALU_Out[WIDTH-1]);
        end

        4'b0010: ALU_Out = A & B;

        4'b0011: ALU_Out = A | B;

        4'b0100: ALU_Out = A ^ B;

        4'b0101: ALU_Out = A << 1;

        4'b0110: ALU_Out = A >> 1;

        4'b0111: ALU_Out = (A < B) ? {{(WIDTH-1){1'b0}}, 1'b1} : {WIDTH{1'b0}};

        default: ALU_Out = {WIDTH{1'b0}};

    endcase
end

assign Zero = (ALU_Out == {WIDTH{1'b0}});
assign Negative = ALU_Out[WIDTH-1];

endmodule