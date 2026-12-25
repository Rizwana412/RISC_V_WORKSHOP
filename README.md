
# RISC-V Workshop | VSDIAT

A practical three-day workshop on RISC-V architecture, assembly programming, ABI concepts, cross-compilation, simulation, and processor verification.

## About the Workshop

This repository contains the programs, implementation files, terminal screenshots, and documentation completed during the VSDIAT RISC-V Workshop.

The workshop provided hands-on experience with the RISC-V instruction set architecture, software toolchains, Spike simulation, and PicoRV32 RTL verification.

## Workshop Objectives

- Understand the fundamentals of RISC-V architecture.
- Compile and execute C programs using GCC and the RISC-V cross compiler.
- Analyze RISC-V assembly instructions.
- Understand integer representation and ABI register conventions.
- Explore memory organization and program sections.
- Debug RISC-V programs using Spike.
- Simulate processor RTL using Icarus Verilog.
- Execute compiled RV32I firmware on the PicoRV32 processor.

## Workshop Schedule

### Day 1: Introduction to RISC-V Architecture

Topics covered:

1. Native GCC compilation and execution.
2. RISC-V cross-compilation and Spike simulation.
3. RISC-V assembly instruction analysis.
4. Integer representation.
5. Spike debugging and register inspection.

**Documentation:** [Day 1 README](Day_1/README.md)

**Screenshots:** [Day 1 Screenshots](Day_1/screenshots/)

### Day 2: RISC-V ABI and Processor Verification

Topics covered:

1. ABI simulation.
2. Sum of numbers from 1 to 9.
3. ABI assembly analysis.
4. Icarus Verilog verification.
5. PicoRV32 CPU verification.
6. RISC-V integer registers and ABI names.
7. Assembly operations.
8. Memory allocation.
9. RV32I C compilation.
10. C program execution on PicoRV32.

**Documentation:** [Day 2 README](Day_2/README.md)

**Screenshots:** [Day 2 Screenshots](Day_2/screenshots/)


### Day 3: Digital Logic Design with TL-Verilog

Topics covered:

1. Combinational logic in Makerchip.
2. Sequential logic: flip-flops, counters, and FSM.
3. Pipelined logic and pipeline stages.
4. Validity and valid signals in pipelines.
5. TL-Verilog timing, transactions, and waveform analysis.

**Documentation:** [Day 3 README](Day_3_Digital_Logic_Design/README.md)

**Screenshots:** [Day 3 Makerchip Screenshots](Day_3_Digital_Logic_Design/README.md#makerchip-screenshots)

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Ubuntu 18.04.6 LTS | Development environment |
| GCC | Native C compilation |
| RISC-V GCC | RISC-V cross-compilation |
| Spike | RISC-V ISA simulation |
| GNU Binutils | Assembly and ELF analysis |
| Icarus Verilog | RTL compilation |
| VVP | Verilog simulation |
| PicoRV32 | RISC-V processor RTL |
| Verilog | Hardware description and testbench |
| TL-Verilog / Makerchip | Digital logic design and simulation |
| C and Assembly | Firmware development |

## Project Highlight: PicoRV32 Firmware Verification

One of the main achievements of this workshop was executing an actual compiled C firmware program on the PicoRV32 processor.

The implementation involved:

1. Writing a freestanding C program.
2. Compiling it for RV32I using the ILP32 ABI.
3. Generating a firmware HEX file.
4. Loading the firmware into the Verilog testbench.
5. Executing the instructions on PicoRV32.
6. Capturing and verifying the processor output.

**Final Verification:**

```text
PicoRV32 CPU Verification
Result address : 0x10000000
CPU result     : 45
Expected result: 45
STATUS: PASS
```

The processor successfully executed the compiled firmware and generated the expected result.

## Repository Structure

```text
RISC_V_WORKSHOP/
│
├── README.md
│
├── Day_1/
│   ├── README.md
│   ├── programs/
│   └── screenshots/
│
├── Day_2/
│   ├── README.md
│   ├── programs/
│   └── screenshots/
│
├── Day_3_Digital_Logic_Design/
│   ├── README.md
│   ├── Module_1_Combinational_Logic/
│   ├── Module_2_Sequential_Logic/
│   ├── Module_3_Pipelined_Logic/
│   └── Module_4_Validity/
│
└── Documentation/
    └── RISC_V_Workshop_Report.pdf
```

## Technical Note

The available Spike proxy kernel was a 64-bit RISC-V executable. Therefore, Spike demonstrations used RV64IMAC.

The PicoRV32 firmware was separately compiled for RV32I with the ILP32 ABI and successfully executed on the processor RTL.

## Learning Outcomes

After completing the workshop, the following practical skills were developed:

- RISC-V architecture fundamentals.
- C cross-compilation.
- Assembly instruction analysis.
- ABI and register conventions.
- Memory and linker-section analysis.
- ISA simulation and debugging.
- Verilog RTL simulation.
- Embedded processor firmware verification.
- TL-Verilog combinational, sequential, and pipelined logic design in Makerchip.

## Workshop Conclusion

The three-day workshop provided practical experience in RISC-V software development and hardware verification.

All 15 practical screenshots and the corresponding day-wise documentation are maintained in this repository.

**Workshop:** VSDIAT RISC-V Workshop  
**Duration:** 3 Days  
**Final CPU Verification:** PASS  

