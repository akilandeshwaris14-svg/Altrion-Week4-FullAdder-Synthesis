module tb_full_adder;

reg a, b, cin;
wire sum, cout;

reg expected_sum;
reg expected_carry;

integer i;
integer errors;

full_adder DUT (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_full_adder);

    errors = 0;

    for (i = 0; i < 8; i = i + 1) begin
        {a, b, cin} = i;

        expected_sum = a ^ b ^ cin;
        expected_carry = (a & b) | (a & cin) | (b & cin);

        #10;

        if ({cout, sum} !== {expected_carry, expected_sum}) begin
            $display("FAIL: a=%b b=%b cin=%b", a, b, cin);
            errors = errors + 1;
        end
    end

    if (errors == 0)
        $display("PASS: ALL 8 TESTS PASSED!");
    else
        $display("FAIL: %0d TESTS FAILED", errors);

    $finish;
end

endmodule

