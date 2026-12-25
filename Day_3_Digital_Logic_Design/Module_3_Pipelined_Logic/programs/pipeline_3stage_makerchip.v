\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $a[7:0] = $rand_a[7:0];
      $b[7:0] = $rand_b[7:0];
   @1
      $sum[8:0] = $a + $b;
   @2
      $mul[17:0] = $sum * 2;
   @3
      $result[17:0] = $mul;
      *passed = *cyc_cnt > 20;
      *failed = 1'b0;
\SV
endmodule
