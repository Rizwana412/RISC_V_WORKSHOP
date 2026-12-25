\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
\TLV
   @0
      $reset = *reset;
      $a[7:0] = $rand_a[7:0];
      $b[7:0] = $rand_b[7:0];
      $op[1:0] = $rand_op[1:0];
   @1
      $result[7:0] = ($op == 2'b00) ? $a + $b :
                     ($op == 2'b01) ? $a - $b :
                     ($op == 2'b10) ? $a & $b : $a | $b;
   @2
      $out[7:0] = $result;
      *passed = *cyc_cnt > 20;
      *failed = 1'b0;
\SV
endmodule
