module logic_gates(input a, input b, output and_o, output or_o, output xor_o, output not_o);
    assign and_o = a & b;
    assign or_o = a | b;
    assign xor_o = a ^ b;
    assign not_o = ~a;
endmodule
module tb_logic_gates;
    reg a, b; wire and_o, or_o, xor_o, not_o;
    logic_gates dut(a, b, and_o, or_o, xor_o, not_o);
    initial begin
        $monitor("a=%b b=%b AND=%b OR=%b XOR=%b NOTa=%b", a, b, and_o, or_o, xor_o, not_o);
        a=0; b=0; #10 a=0; b=1; #10 a=1; b=0; #10 a=1; b=1; #10 $finish;
    end
endmodule
