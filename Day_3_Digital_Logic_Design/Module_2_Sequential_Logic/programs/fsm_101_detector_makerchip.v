\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $in = $rand_in;
   @1
      $state[1:0] = $reset ? 2'b00 :
                    (>>1$state == 2'b00) ? ($in ? 2'b01 : 2'b00) :
                    (>>1$state == 2'b01) ? ($in ? 2'b01 : 2'b10) :
                    (>>1$state == 2'b10) ? ($in ? 2'b11 : 2'b00) :
                                           ($in ? 2'b01 : 2'b10);
      $detected = ($state == 2'b11);
      *passed = *cyc_cnt > 30;
      *failed = 1'b0;
\SV
endmodule
