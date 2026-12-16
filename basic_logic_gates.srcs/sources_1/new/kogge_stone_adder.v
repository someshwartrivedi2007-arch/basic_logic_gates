
module kogge_stone_adder #(
    parameter WIDTH = 4
)(
    input  wire [WIDTH-1:0] A,
    input  wire [WIDTH-1:0] B,
    input  wire             C0,

    output wire [WIDTH-1:0] Sum,
    output wire [WIDTH:1]   C
);

    // Number of prefix stages
    localparam LEVELS = $clog2(WIDTH);

    // Generate and Propagate
    wire [WIDTH-1:0] G;
    wire [WIDTH-1:0] P;

    assign G = A & B;
    assign P = A ^ B;

    // Prefix stage arrays
    wire [WIDTH-1:0] G_stage [0:LEVELS];
    wire [WIDTH-1:0] P_stage [0:LEVELS];

    // Initial stage
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Kogge-Stone prefix network
    generate

        for (genvar s = 0; s < LEVELS; s = s+1) begin : STAGE

            localparam DIST = 1 << s;

            for (genvar i = 0; i < WIDTH; i = i+1) begin : BIT

                if (i >= DIST) begin

                    assign G_stage[s+1][i] =
                        G_stage[s][i] |
                        (P_stage[s][i] &
                         G_stage[s][i-DIST]);

                    assign P_stage[s+1][i] =
                        P_stage[s][i] &
                        P_stage[s][i-DIST];

                end
                else begin

                    assign G_stage[s+1][i] =
                        G_stage[s][i];

                    assign P_stage[s+1][i] =
                        P_stage[s][i];

                end

            end
        end

    endgenerate

    // Carry and Sum computation
    generate

        for (genvar i = 0; i < WIDTH; i = i+1) begin : OUTPUT_LOGIC

            assign C[i+1] =
                G_stage[LEVELS][i] |
                (P_stage[LEVELS][i] & C0);

            if (i == 0) begin

                assign Sum[i] = P[i] ^ C0;

            end
            else begin

                assign Sum[i] = P[i] ^ C[i];

            end

        end

    endgenerate

endmodule
