`timescale 1ns/1ns
module tb_full_adder;
    reg A, B, Cin;
    wire Sum, Cout;
    integer i, errors;

    full_adder uut (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_full_adder);
        errors = 0;
        $display("A B Cin | Sum Cout");
        for (i = 0; i < 8; i = i + 1) begin
            {A, B, Cin} = i[2:0];
            #10;
            $display("%b %b  %b  |  %b    %b", A, B, Cin, Sum, Cout);
            if ({Cout, Sum} !== A + B + Cin) errors = errors + 1;
        end
        if (errors == 0) $display("RESULT: PASS (8/8 cases)");
        else             $display("RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
