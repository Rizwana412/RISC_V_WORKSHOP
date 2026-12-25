\m5_TLV_version 1d: tl-x.org
\m5
   //use(m5-1.0)
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $reset = *reset;
         $a[7:0] = *cyc_cnt[7:0];
         $b[7:0] = 8'd3;
         $op[1:0] = *cyc_cnt[1:0];
      @1
         $alu_out[7:0] = $op == 2'b00 ? $a + $b :
                          $op == 2'b01 ? $a - $b :
                          $op == 2'b10 ? $a & $b :
                                         $a | $b;
      @2
         $result[7:0] = $alu_out;
         `BOGUS_USE($result)
   *passed = *cyc_cnt > 20;
   *failed = 1'b0;
\SV
   endmodule
