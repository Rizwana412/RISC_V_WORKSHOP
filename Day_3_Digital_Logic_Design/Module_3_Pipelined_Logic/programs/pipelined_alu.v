module pipelined_alu(input clk, input rst, input [7:0] a, input [7:0] b, input [1:0] op, output reg [15:0] result);
    reg [7:0] a_reg, b_reg;
    reg [1:0] op_reg;
    always @(posedge clk) begin
        if (rst) begin
            a_reg <= 0; b_reg <= 0; op_reg <= 0; result <= 0;
        end else begin
            a_reg <= a; b_reg <= b; op_reg <= op;
            case (op_reg)
                2'b00: result <= a_reg + b_reg;
                2'b01: result <= a_reg - b_reg;
                2'b10: result <= a_reg * b_reg;
                2'b11: result <= a_reg & b_reg;
            endcase
        end
    end
endmodule

module tb_pipelined_alu;
    reg clk = 0, rst = 1;
    reg [7:0] a = 0, b = 0;
    reg [1:0] op = 0;
    wire [15:0] result;
    pipelined_alu dut(clk, rst, a, b, op, result);
    always #5 clk = ~clk;
    initial begin
        $monitor("time=%0t a=%d b=%d op=%b result=%d", $time, a, b, op, result);
        #12 rst = 0; a = 20; b = 10; op = 2'b00;
        #10 a = 20; b = 10; op = 2'b01;
        #10 a = 6;  b = 7;  op = 2'b10;
        #10 a = 12; b = 10; op = 2'b11;
        #30 $finish;
    end
endmodule
