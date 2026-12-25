module t_flipflop(input clk, input rst, input t, output reg q);
    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else if (t)
            q <= ~q;
    end
endmodule

module tb_t_flipflop;
    reg clk = 0, rst = 1, t = 0;
    wire q;
    t_flipflop dut(clk, rst, t, q);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t rst=%b t=%b q=%b", $time, rst, t, q);
        #12 rst = 0; t = 1;
        #40 t = 0;
        #20 t = 1;
        #30 $finish;
    end
endmodule
