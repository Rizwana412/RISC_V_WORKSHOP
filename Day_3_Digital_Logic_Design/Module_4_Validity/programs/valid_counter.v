module valid_counter(input clk, input rst, input valid, output reg [3:0] count);
    always @(posedge clk) begin
        if (rst)
            count <= 4'b0000;
        else if (valid)
            count <= count + 1;
    end
endmodule

module tb_valid_counter;
    reg clk = 0, rst = 1, valid = 0;
    wire [3:0] count;
    valid_counter dut(clk, rst, valid, count);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t rst=%b valid=%b count=%d", $time, rst, valid, count);
        #12 rst = 0; valid = 1;
        #30 valid = 0;
        #20 valid = 1;
        #30 $finish;
    end
endmodule
