module shift_register(input clk, input rst, input din, output reg [3:0] q);
    always @(posedge clk) begin
        if (rst)
            q <= 4'b0000;
        else
            q <= {q[2:0], din};
    end
endmodule

module tb_shift_register;
    reg clk = 0, rst = 1, din = 0;
    wire [3:0] q;
    shift_register dut(clk, rst, din, q);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t rst=%b din=%b q=%b", $time, rst, din, q);
        #12 rst = 0; din = 1;
        #10 din = 0;
        #10 din = 1;
        #10 din = 1;
        #20 $finish;
    end
endmodule
