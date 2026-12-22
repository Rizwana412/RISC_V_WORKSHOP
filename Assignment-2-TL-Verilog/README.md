# Assignment 2 - TL-Verilog Pipeline Design

**Name:** Rizwana
**Roll No:** 25EG504H50
**Student ID (Digits):** 50450
**Workshop:** RISC-V Workshop - TL-Verilog

---

## 1. Derive Arithmetic Operands from Student ID

My Roll No is 25EG504H50. The numeric part taken for this assignment is 50450.

A = First two digits of 50450 = 50
B = Middle digit of 50450 = 4
C = Last two digits of 50450 = 50
D = Sum of all digits (5+0+4+5+0) = 14

## 2. Select Arithmetic Operation

Last digit of ID = 0
Rule: Last digit 0 -> Y = (A + B) x C

Calculation:
Y = (50 + 4) x 50
Y = 54 x 50
Y = 2700

## 3. Determine Pipeline Depth

Second-last digit of ID = 5
Rule: Second-last digit 5 -> 3-Stage Pipeline

Stage 1 (@1) : $sum = A + B = 54
Stage 2 (@2) : $prod = $sum x C = 2700
Stage 3 (@3) : $Y = $prod = 2700

## 4. Determine Valid Control Condition

First digit of ID = 5
Rule: First digit 5 -> Valid on Alternate Cycles

$valid_in = !*cyc_cnt[0];

Means valid = 1, 0, 1, 0, 1, 0...

## 5. Files in this Folder

- Assignment2.tlv - TL-Verilog Code
- diagram.png - Block Diagram from Makerchip
- waveform.png - Waveform from Makerchip

## 6. Result Verified in Makerchip

- A = 50 (32 in HEX)
- B = 4
- C = 50 (32 in HEX)
- sum = 54 (36 in HEX)
- Y = 2700 (a8c in HEX)
- DIAGRAM, VIZ, WAVEFORM - All Green Tick

## 7. Diagram
![Diagram](./diagram.png)

## 8. Waveform
![Waveform](./waveform.png)

## 9. Waveform Explanation - Theory vs Simulation

Theory: Input is accepted only on alternate cycles because valid_in = 1,0,1,0...
So output should appear 3 cycles later, only when valid_out = 1.
Simulation matches theory: In waveform, when valid_out = 1, Y = 2700 (a8c in HEX).
When valid_out = 0, Y is not meaningful and must be ignored.
This proves data and valid stay aligned through all 3 stages.

## 10. Cycle-by-Cycle Propagation

Assume cyc_cnt starts at 0:

| Cycle | valid_in | Stage 1 sum | Stage 2 prod | Stage 3 Y | valid_out |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 0 | 1 | 54 | - | - | 0 |
| 1 | 0 | - | 2700 | - | 0 |
| 2 | 1 | 54 | - | - | 0 |
| 3 | 0 | - | 2700 | 2700 | 1 |
| 4 | 1 | 54 | - | - | 0 |
| 5 | 0 | - | 2700 | 2700 | 1 |

Data moves one stage per cycle. Valid also moves one stage per cycle.
So Y=2700 appears exactly when valid_out=1, 3 cycles after input.

## 11. Justification of Pipeline Partitioning

Operation Y = (A+B) x C has 2 arithmetic steps, but we need 3 stages:
- Stage 1 does ADD only: sum = A+B = 54. ADD is fast, one stage is enough.
- Stage 2 does MULTIPLY only: prod = sum x C = 2700. MULTIPLY is slower, so it gets its own full stage.
- Stage 3 is OUTPUT REGISTER only: Y = prod. This gives extra register stage to meet 3-stage requirement and aligns valid_out with Y.

This partitioning balances the work, avoids overflow by using 32-bit signals, and keeps valid and data aligned.
