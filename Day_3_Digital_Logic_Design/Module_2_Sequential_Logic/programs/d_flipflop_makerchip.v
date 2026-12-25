\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $d = $rand_d;
   @1
      $q = $reset ? 1'b0 : $d;
      *passed = *cyc_cnt > 20;
      *failed = 1'b0;
\SV
endmodule
