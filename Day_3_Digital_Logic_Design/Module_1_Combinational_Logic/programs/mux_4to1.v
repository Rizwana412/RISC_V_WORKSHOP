module mux_4to1(input [3:0] in, input [1:0] sel, output out);
    assign out = in[sel];
endmodule
module tb_mux_4to1;
    reg [3:0] in; reg [1:0] sel; wire out;
    mux_4to1 dut(in, sel, out);
    integer i;
    initial begin
        in = 4'b1010;
        $monitor("in=%b sel=%b out=%b", in, sel, out);
        for (i=0; i<4; i=i+1) begin sel=i; #10; end
        $finish;
    end
endmodule
