
module brent_kung_adder (
    input  [7:0] A,
    input  [7:0] B,
    input        C0,
    output [7:0] Sum,
    output [8:0] C
);

    // Step 1: Individual Generate and Propagate
    wire [7:0] G, P;

    assign G = A & B;
    assign P = A ^ B;

    // Step 2: First level - Adjacent pairs
    wire G10, P10;
    wire G32, P32;
    wire G54, P54;
    wire G76, P76;

    assign G10 = G[1] | (P[1] & G[0]);
    assign P10 = P[1] & P[0];

    assign G32 = G[3] | (P[3] & G[2]);
    assign P32 = P[3] & P[2];

    assign G54 = G[5] | (P[5] & G[4]);
    assign P54 = P[5] & P[4];

    assign G76 = G[7] | (P[7] & G[6]);
    assign P76 = P[7] & P[6];


    // Step 3: Second level - Groups of four
    wire G30, P30;
    wire G74, P74;

    assign G30 = G32 | (P32 & G10);
    assign P30 = P32 & P10;

    assign G74 = G76 | (P76 & G54);
    assign P74 = P76 & P54;


    // Step 4: Root node - Complete 8-bit group
    wire G70, P70;

    assign G70 = G74 | (P74 & G30);
    assign P70 = P74 & P30;


    // Step 5: Calculate remaining prefixes
    wire G50, P50;
    wire G20, P20;
    wire G40, P40;
    wire G60, P60;

    // Prefix 5:0
    assign G50 = G54 | (P54 & G30);
    assign P50 = P54 & P30;

    // Prefix 2:0
    assign G20 = G[2] | (P[2] & G10);
    assign P20 = P[2] & P10;

    // Prefix 4:0
    assign G40 = G[4] | (P[4] & G30);
    assign P40 = P[4] & P30;

    // Prefix 6:0
    assign G60 = G[6] | (P[6] & G50);
    assign P60 = P[6] & P50;


    // Step 6: Final prefix generate and propagate
    wire [7:0] PG, PP;

    assign PG = {
        G70, G60, G50, G40,
        G30, G20, G10, G[0]
    };

    assign PP = {
        P70, P60, P50, P40,
        P30, P20, P10, P[0]
    };


    // Step 7: Carry calculation
    assign C[0] = C0;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin
            assign C[i+1] = PG[i] | (PP[i] & C0);
        end
    endgenerate


    // Step 8: Sum calculation
    assign Sum = P ^ C[7:0];

endmodule
