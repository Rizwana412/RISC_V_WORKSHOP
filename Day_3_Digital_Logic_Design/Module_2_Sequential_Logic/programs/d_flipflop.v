module d_flipflop(input clk, input rst, input d, output reg q);
    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

module tb_d_flipflop;
    reg clk = 0, rst = 1, d = 0;
    wire q;
    d_flipflop dut(clk, rst, d, q);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t rst=%b d=%b q=%b", $time, rst, d, q);
        #12 rst = 0; d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 $finish;
    end
endmodule
