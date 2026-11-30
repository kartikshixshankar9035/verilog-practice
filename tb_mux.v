module tb_mux;

reg i0, i1, s;
wire y;

integer i;
integer pass_count = 0;
integer fail_count = 0;

mux dut (
    .i0(i0),
    .i1(i1),
    .s(s),
    .y(y)
);

initial begin

    $dumpfile("mux.vcd");
    $dumpvars(0, tb_mux);

    for (i = 0; i < 8; i = i + 1) begin

        {s, i0, i1} = i;
        #10;

        if (y === (s ? i1 : i0)) begin
            $display("PASS: s=%b i0=%b i1=%b y=%b",
                      s, i0, i1, y);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: s=%b i0=%b i1=%b y=%b",
                      s, i0, i1, y);
            fail_count = fail_count + 1;
        end

    end

    $display("-----------------------");
    $display("TOTAL PASS = %0d", pass_count);
    $display("TOTAL FAIL = %0d", fail_count);
    $display("-----------------------");

    $finish;

end

endmodule