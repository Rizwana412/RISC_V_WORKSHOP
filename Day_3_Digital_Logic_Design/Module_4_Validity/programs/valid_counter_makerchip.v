\m5_TLV_version 1d: tl-x.org
\m5
   //use(m5-1.0)
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $reset = *reset;
         $valid = *cyc_cnt[0];
      ?$valid
         @1
            $cnt[7:0] = $reset ? 8'd0 : >>1$cnt + 8'd1;
            `BOGUS_USE($cnt)
   *passed = *cyc_cnt > 20;
   *failed = 1'b0;
\SV
   endmodule
