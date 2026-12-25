\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $in = $rand_in;
   @1
      $q[3:0] = $reset ? 4'b0 : {>>1$q[2:0], $in};
      *passed = *cyc_cnt > 20;
      *failed = 1'b0;
\SV
endmodule
