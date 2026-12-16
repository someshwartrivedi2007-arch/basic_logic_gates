
`timescale 1ns / 1ps

module fulladder;

reg A, B, Cin;
wire Cout, sum;

full_adder_verilog uut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .sum(sum),
    .Cout(Cout)
);

initial begin

    // Test Case 1
    A = 0; B = 0; Cin = 0;
    #10;

    // Test Case 2
    A = 0; B = 0; Cin = 1;
    #10;

    // Test Case 3
    A = 0; B = 1; Cin = 0;
    #10;

    // Test Case 4
    A = 0; B = 1; Cin = 1;
    #10;

    // Test Case 5
    A = 1; B = 0; Cin = 0;
    #10;

    // Test Case 6
    A = 1; B = 0; Cin = 1;
    #10;

    // Test Case 7
    A = 1; B = 1; Cin = 0;
    #10;

    // Test Case 8
    A = 1; B = 1; Cin = 1;
    #10;

    $finish;

end

endmodule
