\m5_TLV_version 1d: tl-x.org
\m5
   
   // ============================================
   // Welcome, new visitors! Try the "Learn" menu.
   // ============================================
   
   //use(m5-1.0)   /// uncomment to use M5 macro library.
\SV
   // Macro providing required top-level module definition, random
   // stimulus support, and Verilator config.
   m5_makerchip_module   // (Expanded in Nav-TLV view.)
\TLV
   // Connect SV inputs to TLV pipesignals
   /inv
      $out = !$in;
   /and
      $out = $a && $b;
   /or
      $out = $a || $b;
   /nor
      $out = !($a || $b);
   /nand
      $out = !($a && $b);
   /xor
      $out = $a ^ $b;
   /xnor
      $out = $a ~^ $b;
   /not
      $out = !$in;
   /inv_mine
      $out = 4;
      $out = !$in1;
   

   // Assert these to end simulation (before the cycle limit).
   *passed = *cyc_cnt > 4;
   *failed = 1'b0;
\SV

   endmodule
