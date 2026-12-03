module tb_ripple_adder;

reg [3:0] A, B;
reg Cin;

wire [3:0] Sum;
wire Cout;

integer pass_count = 0;
integer fail_count = 0;

ripple_adder uut(A, B, Cin, Sum, Cout);

task check;
input [3:0] a, b;
input cin;
reg [4:0] expected;
begin
    A = a;
    B = b;
    Cin = cin;

    #10;

    expected = a + b + cin;

    if ({Cout, Sum} == expected) begin
        $display("PASS: A=%d B=%d Cin=%b Result=%d", A, B, Cin, {Cout,Sum});
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: A=%d B=%d Cin=%b", A, B, Cin);
        fail_count = fail_count + 1;
    end
end
endtask

initial begin

    check(5, 3, 0);
    check(7, 2, 0);
    check(15, 1, 0);
    check(10, 5, 1);
    check(0, 0, 0);
    check(15, 15, 1);
    check(8, 4, 0);
    check(6, 9, 1);

    $display("----------------------");
    $display("TOTAL PASS = %0d", pass_count);
    $display("TOTAL FAIL = %0d", fail_count);
    $display("----------------------");

    $finish;
end

endmodule