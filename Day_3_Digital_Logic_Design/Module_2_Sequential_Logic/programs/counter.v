module counter(input clk, input rst, output reg [3:0] count);
    always @(posedge clk) begin
        if (rst)
            count <= 4'b0000;
        else
            count <= count + 1;
    end
endmodule

module tb_counter;
    reg clk = 0, rst = 1;
    wire [3:0] count;
    counter dut(clk, rst, count);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t rst=%b count=%d (%b)", $time, rst, count, count);
        #12 rst = 0;
        #170 $finish;
    end
endmodule
