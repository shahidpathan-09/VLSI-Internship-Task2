`timescale 1ns/1ns
module tb_half_adder;
    reg A, B;
    wire Sum, Carry;
    integer i, errors;

    half_adder uut (.A(A), .B(B), .Sum(Sum), .Carry(Carry));

    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, tb_half_adder);
        errors = 0;
        $display("A B | Sum Carry");
        for (i = 0; i < 4; i = i + 1) begin
            {A, B} = i[1:0];
            #10;
            $display("%b %b |  %b    %b", A, B, Sum, Carry);
            // check against ordinary addition
            if ({Carry, Sum} !== A + B) errors = errors + 1;
        end
        if (errors == 0) $display("RESULT: PASS (4/4 cases)");
        else             $display("RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
