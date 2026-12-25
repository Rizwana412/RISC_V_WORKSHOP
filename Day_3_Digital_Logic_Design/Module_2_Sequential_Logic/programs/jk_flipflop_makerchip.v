\m5_TLV_version 1d: tl-x.org
\m5
   //use(m5-1.0)
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $reset = *reset;
         $j = *cyc_cnt[1];
         $k = *cyc_cnt[0];
      @1
         $q = $reset ? 1'b0 :
              ($j & $k) ? ~>>1$q :
              $j ? 1'b1 :
              $k ? 1'b0 : >>1$q;
         `BOGUS_USE($q)
   *passed = *cyc_cnt > 20;
   *failed = 1'b0;
\SV
   endmodule
