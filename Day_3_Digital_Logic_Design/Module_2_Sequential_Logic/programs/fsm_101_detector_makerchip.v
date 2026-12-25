\m5_TLV_version 1d: tl-x.org
\m5
   //use(m5-1.0)
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $reset = *reset;
         $in = *cyc_cnt[0];
      @1
         $state[1:0] = $reset ? 2'b00 :
                       (>>1$state == 2'b00) ? ($in ? 2'b01 : 2'b00) :
                       (>>1$state == 2'b01) ? ($in ? 2'b01 : 2'b10) :
                       (>>1$state == 2'b10) ? ($in ? 2'b11 : 2'b00) :
                                              ($in ? 2'b01 : 2'b10);
         $detected = ($state == 2'b11);
         `BOGUS_USE($state $detected)
   *passed = *cyc_cnt > 30;
   *failed = 1'b0;
\SV
   endmodule
