\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $reset = *reset;
   |pipe
      @0
         // Input - Alternate Valid
         $valid_in = !*cyc_cnt[0];
         $A[7:0] = 8'd50;
         $B[7:0] = 8'd4;
         $C[7:0] = 8'd50;
      @1
         // Stage 1 : Addition
         $valid1 = >>1$valid_in;
         $sum[8:0] = >>1$A + >>1$B;
      @2
         // Stage 2 : Multiplication
         $valid2 = >>1$valid1;
         $prod[15:0] = >>1$sum * >>1$C;
      @3
         // Stage 3 : Output
         $valid_out = >>1$valid2;
         $Y[15:0] = >>1$prod;
   *passed = *cyc_cnt > 30;
   *failed = 1'b0;
\SV
   endmodule