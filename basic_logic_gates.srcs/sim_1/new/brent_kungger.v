
`timescale 1ns / 1ps

module bk_simulation;

    // Inputs
    reg [7:0] A;
    reg [7:0] B;
    reg C0;

    // Outputs
    wire [7:0] S;
    wire [8:0] C;

    // DUT
    brent_kung_adder #(
        .WIDTH(8)
    ) DUT (
        .A(A),
        .B(B),
        .C0(C0),
        .Sum(S),
        .C(C)
    );

    initial begin

        $monitor(
            "Time=%0t A=%h B=%h C0=%b C=%b S=%h",
            $time, A, B, C0, C, S
        );

        // Test 1: 5 + 3
        A = 8'h05;
        B = 8'h03;
        C0 = 0;
        #10;

        // Test 2: 15 + 1
        A = 8'h0F;
        B = 8'h01;
        C0 = 0;
        #10;

        // Test 3: 15 + 15 + 1
        A = 8'h0F;
        B = 8'h0F;
        C0 = 1;
        #10;

        // Test 4: 10 + 5 + 1
        A = 8'h0A;
        B = 8'h05;
        C0 = 1;
        #10;

        // Test 5: 7 + 2
        A = 8'h07;
        B = 8'h02;
        C0 = 0;
        #10;

        // Test 6: Full-width carry propagation
        A = 8'hFF;
        B = 8'h01;
        C0 = 0;
        #10;

        // Test 7: Maximum addition
        A = 8'hFF;
        B = 8'hFF;
        C0 = 1;
        #10;

        $finish;

    end

endmodule
