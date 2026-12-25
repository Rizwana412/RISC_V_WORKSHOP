\m5_TLV_version 1d: tl-x.org
\m5
   //use(m5-1.0)
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $reset = *reset;
      @1
         $count[3:0] = $reset ? 4'b0 : >>1$count + 4'd1;
         `BOGUS_USE($count)
   *passed = *cyc_cnt > 20;
   *failed = 1'b0;
\SV
   endmodule
