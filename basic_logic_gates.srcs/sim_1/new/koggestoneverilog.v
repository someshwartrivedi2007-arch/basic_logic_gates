
`timescale 1ns / 1ps

module ks_simulation;

    // Inputs
    reg [3:0] A;
    reg [3:0] B;
    reg C0;

    // Outputs
    wire [3:0] S;
    wire [4:1] C;

    // Instantiate Kogge-Stone Adder
kogge_stone_adder #(
    .WIDTH(4)
) DUT (
    .A(A),
    .B(B),
    .C0(C0),
    .Sum(S),       // Corrected here
    .C(C)
);
    // Apply test inputs
    initial begin

        $monitor(
            "Time=%0t A=%b B=%b C0=%b C=%b S=%b",
            $time, A, B, C0, C, S
        );

        // Test 1: 5 + 3
        A = 4'b0101;
        B = 4'b0011;
        C0 = 0;
        #10;

        // Test 2: 15 + 1
        A = 4'b1111;
        B = 4'b0001;
        C0 = 0;
        #10;

        // Test 3: 15 + 15 + 1
        A = 4'b1111;
        B = 4'b1111;
        C0 = 1;
        #10;

        // Test 4: 10 + 5 + 1
        A = 4'b1010;
        B = 4'b0101;
        C0 = 1;
        #10;

        // Test 5: 7 + 2
        A = 4'b0111;
        B = 4'b0010;
        C0 = 0;
        #10;

        $finish;

    end

endmodule
