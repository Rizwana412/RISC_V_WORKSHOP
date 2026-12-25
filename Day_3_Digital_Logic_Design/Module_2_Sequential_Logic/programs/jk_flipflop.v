module jk_flipflop(input clk, input rst, input j, input k, output reg q);
    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;
                2'b01: q <= 1'b0;
                2'b10: q <= 1'b1;
                2'b11: q <= ~q;
            endcase
        end
    end
endmodule

module tb_jk_flipflop;
    reg clk = 0, rst = 1, j = 0, k = 0;
    wire q;
    jk_flipflop dut(clk, rst, j, k, q);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t rst=%b j=%b k=%b q=%b", $time, rst, j, k, q);
        #12 rst = 0; j = 1; k = 0;
        #20 j = 0; k = 0;
        #20 j = 0; k = 1;
        #20 j = 1; k = 1;
        #40 $finish;
    end
endmodule
