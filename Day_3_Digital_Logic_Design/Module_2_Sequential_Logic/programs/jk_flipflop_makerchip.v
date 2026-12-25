\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $j = $rand_j;
      $k = $rand_k;
   @1
      $q = $reset ? 1'b0 : ($j && $k) ? ~>>1$q : $j ? 1'b1 : $k ? 1'b0 : >>1$q;
      *passed = *cyc_cnt > 20;
      *failed = 1'b0;
\SV
endmodule
