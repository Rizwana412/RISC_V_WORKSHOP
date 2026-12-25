module full_adder(input a, input b, input cin, output sum, output cout);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
module tb_full_adder;
    reg a, b, cin; wire sum, cout;
    full_adder dut(a, b, cin, sum, cout);
    integer i;
    initial begin
        $monitor("a=%b b=%b cin=%b sum=%b cout=%b", a, b, cin, sum, cout);
        for (i=0; i<8; i=i+1) begin {a,b,cin}=i; #10; end
        $finish;
    end
endmodule
