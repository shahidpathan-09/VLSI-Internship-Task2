`timescale 1ns/1ns
// Full adder: adds two 1-bit numbers and a carry-in
module full_adder (
    input  A,
    input  B,
    input  Cin,
    output Sum,
    output Cout
);
    assign Sum  = A ^ B ^ Cin;                          // odd number of 1s
    assign Cout = (A & B) | (B & Cin) | (A & Cin);      // at least two 1s
endmodule
