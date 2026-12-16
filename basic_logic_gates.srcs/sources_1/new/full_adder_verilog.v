
module full_adder_verilog(
    input A,
    input B,
    input Cin,
    output Cout,
    output sum
);

wire s1, c1, c2;

// First Half Adder
half_adder HA1(
    .A(A),
    .B(B),
    .SUM(s1),
    .CARRY(c1)
);

// Second Half Adder
half_adder HA2(
    .A(s1),
    .B(Cin),
    .SUM(sum),
    .CARRY(c2)
);

// Final Carry
assign Cout = c1 | c2;

endmodule
