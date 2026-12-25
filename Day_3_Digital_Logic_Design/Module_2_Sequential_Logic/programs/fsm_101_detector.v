module fsm_101_detector(input clk, input rst, input din, output reg detected);
    reg [1:0] state;
    parameter S0 = 2'b00, S1 = 2'b01, S10 = 2'b10, S101 = 2'b11;
    always @(posedge clk) begin
        if (rst) begin
            state <= S0;
            detected <= 1'b0;
        end else begin
            case (state)
                S0:   state <= din ? S1 : S0;
                S1:   state <= din ? S1 : S10;
                S10:  state <= din ? S101 : S0;
                S101: state <= din ? S1 : S10;
            endcase
            detected <= (state == S10 && din == 1'b1);
        end
    end
endmodule

module tb_fsm_101_detector;
    reg clk = 0, rst = 1, din = 0;
    wire detected;
    fsm_101_detector dut(clk, rst, din, detected);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t rst=%b din=%b detected=%b", $time, rst, din, detected);
        #12 rst = 0; din = 1;
        #10 din = 0;
        #10 din = 1;
        #10 din = 0;
        #10 din = 1;
        #20 $finish;
    end
endmodule
