module valid_pipeline(input clk, input rst, input valid_in, input [7:0] a, input [7:0] b,
                      output reg valid_out, output reg [8:0] sum);
    reg valid_reg;
    reg [7:0] a_reg, b_reg;
    always @(posedge clk) begin
        if (rst) begin
            valid_reg <= 0; valid_out <= 0;
            a_reg <= 0; b_reg <= 0; sum <= 0;
        end else begin
            valid_reg <= valid_in;
            a_reg <= a; b_reg <= b;
            valid_out <= valid_reg;
            sum <= a_reg + b_reg;
        end
    end
endmodule

module tb_valid_pipeline;
    reg clk = 0, rst = 1, valid_in = 0;
    reg [7:0] a = 0, b = 0;
    wire valid_out;
    wire [8:0] sum;
    valid_pipeline dut(clk, rst, valid_in, a, b, valid_out, sum);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t valid_in=%b a=%d b=%d | valid_out=%b sum=%d", $time, valid_in, a, b, valid_out, sum);
        #12 rst = 0; valid_in = 1; a = 10; b = 20;
        #10 valid_in = 0; a = 99; b = 99;
        #10 valid_in = 1; a = 5; b = 7;
        #30 $finish;
    end
endmodule
