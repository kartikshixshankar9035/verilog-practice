module tb_full_adder;
reg a;
reg b;
reg cin;
wire sum;
wire cout;

integer i;
integer pass_count=0;
integer fail_count=0;

full_adder uut (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile("full_adder.vcd");
$dumpvars(0, tb_full_adder);
        
    $display("Starting testbench for full_adder...");
    for (i = 0; i < 8; i = i + 1) begin
        {a, b, cin} = i;
        #10; // Wait for 10 time units
        if (sum !== (a ^ b ^ cin) || cout !== ((a & b) | (b & cin) | (a & cin))) begin
            $display("Test failed for a=%b, b=%b, cin=%b: sum=%b, cout=%b", a, b, cin, sum, cout);
            fail_count = fail_count + 1;
        end else begin
            pass_count = pass_count + 1;
        end
    end

    $display("Test completed. Passed: %d, Failed: %d", pass_count, fail_count);
    $finish;            
end
endmodule