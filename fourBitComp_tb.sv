`timescale 1ns/1ps

module FourBitComparator_tb;

    // Inputs
    reg [3:0] a, b;

    // Output
    wire agtb;

    // Instantiate DUT
    FourBitComparator dut (
        .a(a),
        .b(b),
        .agtb(agtb)
    );

    integer i, j;
    reg expected;

    integer total_tests;
    integer fail_count;

    initial begin
        total_tests = 0;
        fail_count  = 0;

        $display("=== 4-bit Comparator Testbench (a > b) ===");
        $display("   a     b   | DUT_out Expected | Result");
        $display("-----------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i;
                b = j;
                #1; // wait for propagation

                expected = (i > j);
                total_tests = total_tests + 1;

                if (agtb !== expected) begin
                    fail_count = fail_count + 1;
                    $display("a=%4b b=%4b |   %b        %b     | FAIL",
                              a, b, agtb, expected);
                end else begin
                    $display("a=%4b b=%4b |   %b        %b     | PASS",
                              a, b, agtb, expected);
                end
            end
        end

        $display("-----------------------------------------");
        $display("Total tests run : %0d", total_tests);
        $display("Total failures  : %0d", fail_count);
        $display("Total passed    : %0d", total_tests - fail_count);
        $display("=== Testing Complete ===");

        $stop;
    end

endmodule
