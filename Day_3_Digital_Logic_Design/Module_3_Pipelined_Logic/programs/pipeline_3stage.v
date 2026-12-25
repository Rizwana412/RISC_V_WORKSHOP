module pipeline_3stage(input clk, input rst, input [7:0] a, input [7:0] b, input [7:0] c, output reg [15:0] result);
    reg [7:0] a1, b1, c1;
    reg [8:0] sum2;
    reg [7:0] c2;
    always @(posedge clk) begin
        if (rst) begin
            a1 <= 0; b1 <= 0; c1 <= 0; sum2 <= 0; c2 <= 0; result <= 0;
        end else begin
            a1 <= a; b1 <= b; c1 <= c;
            sum2 <= a1 + b1; c2 <= c1;
            result <= sum2 * c2;
        end
    end
endmodule

module tb_pipeline_3stage;
    reg clk = 0, rst = 1;
    reg [7:0] a = 0, b = 0, c = 0;
    wire [15:0] result;
    pipeline_3stage dut(clk, rst, a, b, c, result);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t a=%d b=%d c=%d result=%d", $time, a, b, c, result);
        #12 rst = 0; a = 2; b = 3; c = 4;
        #10 a = 5; b = 5; c = 2;
        #10 a = 1; b = 9; c = 10;
        #40 $finish;
    end
endmodule
