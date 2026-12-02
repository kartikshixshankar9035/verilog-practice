module tb_mux4;

reg i0, i1, i2, i3;
reg s1, s0;
wire y;

integer pass_count = 0;
integer fail_count = 0;

mux4 uut (
    .i0(i0), .i1(i1),
    .i2(i2), .i3(i3),
    .s1(s1), .s0(s0),
    .y(y)
);

initial begin

    $dumpfile("mux4.vcd");
    $dumpvars(0, tb_mux4);

    i0=0; i1=1; i2=0; i3=1;

    s1=0; s0=0; #10;
    if (y == i0) pass_count = pass_count + 1;
    else fail_count = fail_count + 1;

    s1=0; s0=1; #10;
    if (y == i1) pass_count = pass_count + 1;
    else fail_count = fail_count + 1;

    s1=1; s0=0; #10;
    if (y == i2) pass_count = pass_count + 1;
    else fail_count = fail_count + 1;

    s1=1; s0=1; #10;
    if (y == i3) pass_count = pass_count + 1;
    else fail_count = fail_count + 1;

    $display("PASS = %0d", pass_count);
    $display("FAIL = %0d", fail_count);

    $finish;
end

endmodule