\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $valid = $rand_valid;
      $a[7:0] = $rand_a[7:0];
      $b[7:0] = $rand_b[7:0];
   @1
      ?$valid
         $sum[8:0] = $a + $b;
   @2
      ?$valid
         $result[8:0] = $sum;
      *passed = *cyc_cnt > 20;
      *failed = 1'b0;
\SV
endmodule
