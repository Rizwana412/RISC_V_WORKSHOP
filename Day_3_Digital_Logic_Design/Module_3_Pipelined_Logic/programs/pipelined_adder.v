module pipelined_adder(input clk, input rst, input [7:0] a, input [7:0] b, output reg [8:0] sum);
    reg [7:0] a_reg, b_reg;
    always @(posedge clk) begin
        if (rst) begin
            a_reg <= 0; b_reg <= 0; sum <= 0;
        end else begin
            a_reg <= a;
            b_reg <= b;
            sum <= a_reg + b_reg;
        end
    end
endmodule

module tb_pipelined_adder;
    reg clk = 0, rst = 1;
    reg [7:0] a = 0, b = 0;
    wire [8:0] sum;
    pipelined_adder dut(clk, rst, a, b, sum);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t a=%d b=%d sum=%d", $time, a, b, sum);
        #12 rst = 0; a = 10; b = 20;
        #10 a = 5;  b = 7;
        #10 a = 100; b = 50;
        #30 $finish;
    end
endmodule
