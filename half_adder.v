`timescale 1ns/1ns
// Half adder: adds two 1-bit numbers
module half_adder (
    input  A,
    input  B,
    output Sum,
    output Carry
);
    assign Sum   = A ^ B;   // 1 when the inputs differ
    assign Carry = A & B;   // 1 when both inputs are 1
endmodule
