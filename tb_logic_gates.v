`timescale 1ns/1ns
module tb_logic_gates;
    reg A, B;
    wire y_and, y_or, y_not, y_nand, y_nor, y_xor;
    integer i, errors;

    and_gate  u1 (.A(A), .B(B), .Y(y_and));
    or_gate   u2 (.A(A), .B(B), .Y(y_or));
    not_gate  u3 (.A(A),        .Y(y_not));
    nand_gate u4 (.A(A), .B(B), .Y(y_nand));
    nor_gate  u5 (.A(A), .B(B), .Y(y_nor));
    xor_gate  u6 (.A(A), .B(B), .Y(y_xor));

    initial begin
        $dumpfile("logic_gates.vcd");
        $dumpvars(0, tb_logic_gates);
        errors = 0;
        $display("A B | AND OR NOT NAND NOR XOR");
        for (i = 0; i < 4; i = i + 1) begin
            {A, B} = i[1:0];
            #10;
            $display("%b %b |  %b   %b   %b   %b    %b   %b", A, B, y_and, y_or, y_not, y_nand, y_nor, y_xor);
            if ({y_and, y_or, y_not, y_nand, y_nor, y_xor} !==
                {A&B, A|B, ~A, ~(A&B), ~(A|B), A^B}) errors = errors + 1;
        end
        if (errors == 0) $display("RESULT: PASS (4/4 cases)");
        else             $display("RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
