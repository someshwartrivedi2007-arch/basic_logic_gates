
`timescale 1ns / 1ps

module rc_simulation;

reg [3:0] A;
reg [3:0] B;
reg Cin;

wire [3:0] Sum;
wire Cout;

ripple_carry_adder uut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    // Test Case 1: 1 + 2
    A = 4'b0001;
    B = 4'b0010;
    Cin = 0;
    #10;

    // Test Case 2: 3 + 5
    A = 4'b0011;
    B = 4'b0101;
    Cin = 0;
    #10;

    // Test Case 3: 7 + 1
    A = 4'b0111;
    B = 4'b0001;
    Cin = 0;
    #10;

    // Test Case 4: 15 + 1
    A = 4'b1111;
    B = 4'b0001;
    Cin = 0;
    #10;

    // Test Case 5: 15 + 15
    A = 4'b1111;
    B = 4'b1111;
    Cin = 0;
    #10;

    // Test Case 6: 10 + 5 + 1
    A = 4'b1010;
    B = 4'b0101;
    Cin = 1;
    #10;

    // Test Case 7: 0 + 0
    A = 4'b0000;
    B = 4'b0000;
    Cin = 0;
    #10;

    // Test Case 8: 9 + 6
    A = 4'b1001;
    B = 4'b0110;
    Cin = 0;
    #10;

    $finish;
end

endmodule
