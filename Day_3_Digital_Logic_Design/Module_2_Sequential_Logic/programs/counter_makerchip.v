\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   $reset = *reset;
   $cnt[3:0] = $reset ? 4'b0 : >>1$cnt + 4'd1;
   *passed = *cyc_cnt > 20;
   *failed = 1'b0;
\SV
endmodule
