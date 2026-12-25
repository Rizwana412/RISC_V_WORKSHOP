\m5_TLV_version 1d: tl-x.org
\m5
   //use(m5-1.0)
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $reset = *reset;
         $serial_in = *cyc_cnt[1];
      @1
         $shift[3:0] = $reset ? 4'b0 : {>>1$shift[2:0], $serial_in};
         `BOGUS_USE($shift)
   *passed = *cyc_cnt > 20;
   *failed = 1'b0;
\SV
   endmodule
