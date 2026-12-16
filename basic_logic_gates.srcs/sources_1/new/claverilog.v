
`timescale 1ns / 1ps

module claverilog;

    reg [3:0] A;
    reg [3:0] B;
    reg Cin;

    wire C1, C2, C3;
    wire S0, S1, S2, S3;

    // Instantiate CLA
    cla uut(
        .A(A),
        .B(B),
        .Cin(Cin),
        .C1(C1),
        .C2(C2),
        .C3(C3),
        .S0(S0),
        .S1(S1),
        .S2(S2),
        .S3(S3)
    );

    initial begin

        $monitor("Time=%0t A=%b B=%b Cin=%b | Sum=%b%b%b%b | C1=%b C2=%b C3=%b",
                 $time, A, B, Cin, S3, S2, S1, S0, C1, C2, C3);

        A = 4'b0000; B = 4'b0000; Cin = 0;
        #10;

        A = 4'b0011; B = 4'b0101; Cin = 0;
        #10;

        A = 4'b1111; B = 4'b0001; Cin = 0;
        #10;

        A = 4'b1010; B = 4'b0101; Cin = 1;
        #10;

        A = 4'b1111; B = 4'b1111; Cin = 1;
        #10;

        $finish;
    end

endmodule
 