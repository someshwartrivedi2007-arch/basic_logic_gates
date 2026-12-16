
module ripple_carry_adder(
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] Sum,
    output Cout
);

wire [2:0] C;

// First Full Adder
full_adder_verilog FA0(
    .A(A[0]),
    .B(B[0]),
    .Cin(Cin),
    .sum(Sum[0]),
    .Cout(C[0])
);

// Second Full Adder
full_adder_verilog FA1(
    .A(A[1]),
    .B(B[1]),
    .Cin(C[0]),
    .sum(Sum[1]),
    .Cout(C[1])
);

// Third Full Adder
full_adder_verilog FA2(
    .A(A[2]),
    .B(B[2]),
    .Cin(C[1]),
    .sum(Sum[2]),
    .Cout(C[2])
);

// Fourth Full Adder
full_adder_verilog FA3(
    .A(A[3]),
    .B(B[3]),
    .Cin(C[2]),
    .sum(Sum[3]),
    .Cout(Cout)
);

endmodule
