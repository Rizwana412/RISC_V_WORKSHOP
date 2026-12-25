\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $valid = $rand_valid;
   @1
      ?$valid
         $count[7:0] = $reset ? 8'b0 : >>1$count + 1;
      *passed = *cyc_cnt > 20;
      *failed = 1'b0;
\SV
endmodule
