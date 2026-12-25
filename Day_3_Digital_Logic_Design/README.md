# Day 3: Digital Logic Design with Verilog HDL

## Overview
Day 3 covers digital logic design using Verilog and TL-Verilog in Makerchip.
Programs were simulated in VM using Icarus Verilog (iverilog). The counter
was also verified in Makerchip waveform.

---

## Module 1: Combinational Logic

In combinational logic, output depends only on present inputs.
There is no clock and no memory. When input changes, output changes
immediately after gate delay.

Examples: logic gates, adder, multiplexer, decoder, encoder.

### Logic Gates
- AND: output 1 only when both inputs are 1. `y = a & b`
- OR: output 1 when any input is 1. `y = a | b`
- XOR: output 1 when inputs are different. `y = a ^ b`
- NOT: output is opposite of input. `y = ~a`

Programs: `logic_gates.v`, `logic_gates_makerchip.v`

![Introduction to Logic](Module_1_Combinational_Logic/screenshots/02_Introduction_to_Logic.png)
![Logic Gates Diagram](Module_1_Combinational_Logic/screenshots/Logic_Gates_Diagram.png)
![Logic Gates Waveform](Module_1_Combinational_Logic/screenshots/Logic_Gates_Waveform.png)

### Half Adder
Half Adder adds two 1-bit numbers. It has no carry input.
- Sum = `a ^ b`
- Carry = `a & b`

| A | B | Sum | Carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

Program: `half_adder_makerchip.v`

![Half Adder](Module_1_Combinational_Logic/screenshots/Half_Adder.png)
![Half Adder Diagram](Module_1_Combinational_Logic/screenshots/Half_Adder_Diagram.png)

### Full Adder
Full Adder adds two bits and carry-in. It is used to build multi-bit adders.
- Sum = `a ^ b ^ cin`
- Carry = `(a & b) | (b & cin) | (a & cin)`

Programs: `full_adder.v`, `full_adder_makerchip.v`

![Full Adder](Module_1_Combinational_Logic/screenshots/Full_Adder.png)
![Full Adder Diagram](Module_1_Combinational_Logic/screenshots/Full_Adder_Diagram.png)

### Multiplexer (MUX)
Multiplexer selects one input from many inputs using select lines.
4-to-1 MUX has 4 inputs, 2 select lines and 1 output.
- sel = 00: output = in0
- sel = 01: output = in1
- sel = 10: output = in2
- sel = 11: output = in3

Program: `mux_4to1.v`

![Basic Mux Implementation](Module_1_Combinational_Logic/screenshots/03_Basic_Mux_Implementation.png)
![Basic Mux Diagram](Module_1_Combinational_Logic/screenshots/Basic_Mux_Diagram.png)
![Wide Mux](Module_1_Combinational_Logic/screenshots/Wide_Mux.png)
![Wide Mux Diagram](Module_1_Combinational_Logic/screenshots/Wide_Mux_Diagram.png)

### Combinational Logic Lab
![Combinational Logic Lab](Module_1_Combinational_Logic/screenshots/04_Combinational_Logic_Lab.png)
![Combinational Logic Lab Diagram](Module_1_Combinational_Logic/screenshots/Combinational_Logic_Lab_Diagram.png)

---

## Module 2: Sequential Logic

In sequential logic, output depends on present input and previous state.
Clock is used. Flip-flops store 1 bit of data, so sequential circuits
have memory.

### D Flip-Flop
D Flip-Flop stores input D at clock edge. `Q_next = D`
Program: `d_flipflop.v`

### JK Flip-Flop
- J=0, K=0: Hold previous value
- J=0, K=1: Reset, Q=0
- J=1, K=0: Set, Q=1
- J=1, K=1: Toggle Q

Program: `jk_flipflop.v`

### T Flip-Flop
When T=1, output toggles at every clock. When T=0, output holds.
Program: `t_flipflop.v`

### Shift Register
Shift Register shifts stored bits left or right at every clock.
Used for serial to parallel and parallel to serial conversion.
Program: `shift_register.v`

### Counter
4-bit Up Counter counts 0,1,2,...15 and then wraps back to 0.
At every clock edge, count increments by 1 when reset is 0.
Programs: `counter.v`, `counter_makerchip.v`

### FSM 101 Sequence Detector
Finite State Machine detects pattern 101 in serial input stream.
States represent how much of pattern is matched: no match, 1 matched,
10 matched, and 101 detected.
Program: `fsm_101_detector.v`


### Module 2 Screenshots
![D Flip-Flop Output](Module_2_Sequential_Logic/screenshots/d_flipflop_output.png)
![JK Flip-Flop Output](Module_2_Sequential_Logic/screenshots/jk_flipflop_output.png)
![T Flip-Flop Output](Module_2_Sequential_Logic/screenshots/t_flipflop_output.png)
![Shift Register Output](Module_2_Sequential_Logic/screenshots/shift_register_output.png)
![Counter Output](Module_2_Sequential_Logic/screenshots/counter_output.png)
![FSM 101 Detector Output](Module_2_Sequential_Logic/screenshots/fsm_101_detector_output.png)

---

## Module 3: Pipelined Logic

Pipelining divides a big task into small stages. Registers are placed
between stages. Different data items are processed in different stages
at the same time.

- Latency: time for first result, increases with stages
- Throughput: results per clock, becomes 1 result per clock after pipeline fills

Example 3-stage pipeline for (a + b) * c:
- Stage 1: temp = a + b
- Stage 2: result = temp * c
- Stage 3: output register

In TL-Verilog, @0, @1, @2 represent pipeline stages. Signals move
from one stage to next stage automatically at clock edge.

Programs: `pipelined_adder.v`, `pipelined_alu.v`,
`pipeline_3stage.v`, `pipelined_makerchip.v`

Pipelined ALU performs add, subtract, multiply and AND operations
based on opcode, and gives output after pipeline delay.


### Module 3 Screenshots
![Pipelined Adder Output](Module_3_Pipelined_Logic/screenshots/pipelined_adder_output.png)
![Pipelined ALU Output](Module_3_Pipelined_Logic/screenshots/pipelined_alu_output.png)
![3-Stage Pipeline Output](Module_3_Pipelined_Logic/screenshots/pipeline_3stage_output.png)

---

## Module 4: Validity

In pipeline, every cycle data may not be valid. So a valid signal
travels along with data through pipeline stages.

- valid_in = 1 means input data is correct and should be processed
- valid_in = 0 means input is garbage, ignore it
- valid_out = 1 means output data is correct and can be trusted

In TL-Verilog, `?$valid` means signal is valid only when valid is 1.
This saves power and avoids using wrong data.

Programs: `valid_pipeline.v`, `valid_counter.v`, `validity_makerchip.v`

Valid Counter increments only when valid = 1, otherwise it holds value.


### Module 4 Screenshots
![Valid Pipeline Output](Module_4_Validity/screenshots/valid_pipeline_output.png)
![Valid Counter Output](Module_4_Validity/screenshots/valid_counter_output.png)

---

## Module 5: Wrap-Up
Day 3 summary is in `Module_5_Wrap_Up/programs/summary.txt`.

Key learning:
- Combinational logic has no clock and no memory
- Sequential logic uses clock and flip-flops for memory
- Pipelining increases throughput using stages
- Validity ensures only correct data is used in pipeline
- These concepts are base for RISC-V processor pipeline design

## Tools Used
- Makerchip online IDE
- TL-Verilog
- Verilog HDL
- Icarus Verilog (iverilog) in VM

## Conclusion
Combinational, sequential, pipelined and validity concepts were
implemented and simulated successfully using Verilog and Makerchip.


## Makerchip Screenshots

### Module_2_Sequential_Logic

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_135829.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_135842.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_135931.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_135950.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140026.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140037.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140117.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140129.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140201.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140212.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140245.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140255.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140509.png)

![Module_2_Sequential_Logic](Module_2_Sequential_Logic/screenshots/makerchip_140521.png)

### Module_3_Pipelined_Logic

![Module_3_Pipelined_Logic](Module_3_Pipelined_Logic/screenshots/makerchip_141146.png)

![Module_3_Pipelined_Logic](Module_3_Pipelined_Logic/screenshots/makerchip_141153.png)

![Module_3_Pipelined_Logic](Module_3_Pipelined_Logic/screenshots/makerchip_141203.png)

![Module_3_Pipelined_Logic](Module_3_Pipelined_Logic/screenshots/makerchip_141351.png)

![Module_3_Pipelined_Logic](Module_3_Pipelined_Logic/screenshots/makerchip_141403.png)

![Module_3_Pipelined_Logic](Module_3_Pipelined_Logic/screenshots/makerchip_141617.png)

![Module_3_Pipelined_Logic](Module_3_Pipelined_Logic/screenshots/makerchip_141636.png)

### Module_4_Validity

![Module_4_Validity](Module_4_Validity/screenshots/makerchip_141755.png)

![Module_4_Validity](Module_4_Validity/screenshots/makerchip_141805.png)

![Module_4_Validity](Module_4_Validity/screenshots/makerchip_142044.png)

![Module_4_Validity](Module_4_Validity/screenshots/makerchip_142055.png)

