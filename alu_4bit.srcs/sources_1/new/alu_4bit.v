`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.01.2026 00:01:55
// Design Name: 
// Module Name: alu_4bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ALU_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] ALU_Sel,
    output reg [3:0] Result,
    output reg CarryOut,
    output Zero
);

always @(*) begin
    CarryOut = 0;
    case (ALU_Sel)
        3'b000: {CarryOut, Result} = A + B;        // ADD
        3'b001: {CarryOut, Result} = A - B;        // SUB
        3'b010: Result = A & B;                    // AND
        3'b011: Result = A | B;                    // OR
        3'b100: Result = A ^ B;                    // XOR
        3'b101: Result = (A < B) ? 4'b0001 : 4'b0000; // SLT
        default: Result = 4'b0000;
    endcase
end

assign Zero = (Result == 4'b0000);

endmodule

//tb
`timescale 1ns / 1ps

module tb_ALU_4bit;

    reg  [3:0] A;
    reg  [3:0] B;
    reg  [2:0] ALU_Sel;

    wire [3:0] Result;
    wire CarryOut;
    wire Zero;

    // Instantiate the ALU
    ALU_4bit uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .Result(Result),
        .CarryOut(CarryOut),
        .Zero(Zero)
    );

    initial begin
        // Monitor signals
      //  $monitor("Time=%0t | A=%b B=%b Sel=%b | Result=%b Carry=%b Zero=%b",
               //   $time, A, B, ALU_Sel, Result, CarryOut, Zero);

        // Test ADD
        A = 4'b0001; B = 4'b0101; ALU_Sel = 3'b000; #10; // 3 + 5 = 8

        // Test SUB
        A = 4'b1110; B = 4'b1000; ALU_Sel = 3'b001; #10; // 6 - 3 = 3

        // Test AND
        A = 4'b1100; B = 4'b1010; ALU_Sel = 3'b010; #10;

        // Test OR
        A = 4'b1110; B = 4'b1011; ALU_Sel = 3'b011; #10;

        // Test XOR
        A = 4'b1100; B = 4'b1010; ALU_Sel = 3'b100; #10;

        // Test SLT
        A = 4'b0010; B = 4'b0100; ALU_Sel = 3'b101; #10;

        // Test ZERO flag
        A = 4'b0000; B = 4'b0000; ALU_Sel = 3'b000; #10;

        $stop;
    end

endmodule

