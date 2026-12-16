
module cla(
    input [3:0] A,
    input [3:0] B,
    input Cin,

    output C1, C2, C3, C4,
    output S0, S1, S2, S3
);

    wire [3:0] P;
    wire [3:0] G;

    // Half Adders
    half_adder HA0(
        .A(A[0]), .B(B[0]),
        .SUM(P[0]), .CARRY(G[0])
    );

    half_adder HA1(
        .A(A[1]), .B(B[1]),
        .SUM(P[1]), .CARRY(G[1])
    );

    half_adder HA2(
        .A(A[2]), .B(B[2]),
        .SUM(P[2]), .CARRY(G[2])
    );

    half_adder HA3(
        .A(A[3]), .B(B[3]),
        .SUM(P[3]), .CARRY(G[3])
    );

    // Carry Lookahead Logic
    assign C1 = G[0] | (P[0] & Cin);

    assign C2 = G[1] |
                (P[1] & G[0]) |
                (P[1] & P[0] & Cin);

    assign C3 = G[2] |
                (P[2] & G[1]) |
                (P[2] & P[1] & G[0]) |
                (P[2] & P[1] & P[0] & Cin);

    assign C4 = G[3] |
                (P[3] & G[2]) |
                (P[3] & P[2] & G[1]) |
                (P[3] & P[2] & P[1] & G[0]) |
                (P[3] & P[2] & P[1] & P[0] & Cin);

    // Sum Logic
    assign S0 = P[0] ^ Cin;
    assign S1 = P[1] ^ C1;
    assign S2 = P[2] ^ C2;
    assign S3 = P[3] ^ C3;

endmodule
