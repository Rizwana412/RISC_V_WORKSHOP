
# Day 2: RISC-V ABI, Assembly and Processor Verification

## Overview

Day 2 of the VSDIAT RISC-V Workshop focuses on the RISC-V Application Binary Interface (ABI), assembly instructions, integer registers, memory organization, cross-compilation, and processor verification using PicoRV32 RTL.

The practical exercises demonstrate how C programs are compiled into RISC-V machine code and executed using simulation tools.

## Software and Tools

- Ubuntu Linux 18.04.6 LTS
- RISC-V GCC Cross Compiler
- Spike RISC-V ISA Simulator
- RISC-V GNU Binutils
- Icarus Verilog 10.3
- VVP Simulator
- PicoRV32 RTL

---

## Practical 1: ABI Simulation

**Objective:** Understand function calling conventions and return values using the RISC-V ABI.

**Program:** `abi_sum_1_to_9.c`

**Implementation:**
- Implemented a function to calculate the sum from 1 to 9.
- Passed the function argument through the a0 register.
- Returned the calculated result through a0.
- Executed the program using Spike.

**Compilation:**
```bash
riscv64-unknown-elf-gcc -march=rv64imac -mabi=lp64 -O0 -g -fno-inline -fno-omit-frame-pointer abi_sum_1_to_9.c -o abi_sum_1_to_9.elf
```

**Simulation:**
```bash
spike --isa=RV64IMAC $HOME/riscv_workshop_collaterals/riscv-pk/build/pk ./abi_sum_1_to_9.elf
```

**Output:**
```text
RISC-V ABI Demonstration
Sum of numbers from 1 to 9 = 45
```

**Result:** Successfully demonstrated function calling and return-value handling using the RISC-V ABI.

![ABI Simulation](screenshots/01_ABI_Simulation.png)

---

## Practical 2: Sum of Numbers from 1 to 9

**Objective:** Execute the official workshop C program using the RISC-V cross compiler and Spike simulator.

**Program:** `sum1ton.c`

**Implementation:**
- Used the official workshop sample program.
- Compiled the program for RV64IMAC.
- Executed it using Spike and the proxy kernel.

**Compilation:**
```bash
riscv64-unknown-elf-gcc -march=rv64imac -mabi=lp64 -O0 -g sum1ton.c -o sum1ton.elf
```

**Simulation:**
```bash
spike --isa=RV64IMAC $HOME/riscv_workshop_collaterals/riscv-pk/build/pk ./sum1ton.elf
```

**Output:**
```text
Sum from 1 to 9 is 45
```

**Result:** Successfully executed the workshop sample and verified the sum as 45.

![ABI Sum](screenshots/02_ABI_Sum_1_to_9.png)

---

## Practical 3: ABI Assembly Analysis

**Objective:** Analyze how function calls, arguments, return values, and stack operations are represented in RISC-V assembly.

**Program:** `abi_sum_1_to_9.elf`

**Command:**
```bash
riscv64-unknown-elf-objdump -d -M no-aliases --disassemble=main abi_sum_1_to_9.elf
```

Function analysis:
```bash
riscv64-unknown-elf-objdump -d -M no-aliases --disassemble=sum_numbers abi_sum_1_to_9.elf
```

**Instructions Observed:**
- a0: Function argument and return value register.
- jal: Function call.
- lw and sw: Memory access.
- add and addiw: Arithmetic operations.
- bge: Conditional branch.
- c.jr: Function return in the compressed instruction set.

**Result:** Successfully analyzed RISC-V ABI function calls and assembly instructions.

![ABI Assembly](screenshots/03_ABI_Assembly.png)

---

## Practical 4: Icarus Verilog Installation and Verification

**Objective:** Verify the Verilog simulation environment required for processor RTL simulation.

**Tools:** Icarus Verilog and VVP.

**Commands:**
```bash
iverilog -V
vvp -V
```

**Result:** Successfully verified Icarus Verilog 10.3 and its simulation runtime.

![Icarus Verilog](screenshots/04_Icarus_Verilog.png)

---

## Practical 5: PicoRV32 CPU Verification

**Objective:** Verify the PicoRV32 processor using a Verilog testbench.

**Files:**
- `picorv32_sum.c`
- `picorv32_start.S`
- `picorv32_linker.ld`
- `picorv32_testbench.v`
- `firmware32.hex`

**Implementation:**
1. Developed a freestanding C program to calculate the sum from 1 to 9.
2. Compiled the program for RV32I.
3. Converted the compiled binary into a HEX memory initialization file.
4. Integrated the firmware with the PicoRV32 RTL.
5. Simulated the processor using Icarus Verilog and VVP.
6. Verified the processor result using a memory-mapped output address.

**Compilation:**
```bash
iverilog -g2012 -Wall -s picorv32_testbench -o picorv32_sim ~/riscv_workshop_collaterals/picorv32.v picorv32_testbench.v
```

**Simulation:**
```bash
vvp picorv32_sim
```

**Verification:**
- Result address: 0x10000000
- Actual result: 45
- Expected result: 45
- Status: PASS

**Result:** Successfully verified the PicoRV32 processor using the Verilog testbench.

![CPU Verification](screenshots/05_CPU_Verification.png)

---

## Practical 6: RISC-V ABI 32 Integer Registers

**Objective:** Understand the 32 integer registers and their ABI naming conventions.

RV32I contains 32 integer registers, x0 to x31. Each register is 32 bits wide.

**Register Groups:**
- x0: Zero register
- x1: Return address
- x2: Stack pointer
- x3-x4: Global and thread pointers
- x5-x7: Temporary registers
- x8-x9: Saved registers
- x10-x17: Argument and return-value registers
- x18-x27: Saved registers
- x28-x31: Temporary registers

**Reference File:** `riscv_abi_registers.txt`

**Result:** Successfully studied all 32 RISC-V integer registers and their ABI names.

![ABI Registers](screenshots/06_ABI_32_Registers.png)

---

## Practical 7: RISC-V Assembly Operations

**Objective:** Examine the RV32I machine instructions generated from the compiled C firmware.

**Command:**
```bash
riscv64-unknown-elf-objdump -d -M no-aliases picorv32_sum.elf
```

**Instructions Analyzed:**

| Instruction | Purpose |
|---|---|
| ADD | Register addition |
| ADDI | Immediate addition |
| LW | Load word |
| SW | Store word |
| BGEU | Unsigned conditional branch |
| LUI | Load upper immediate |
| JAL | Jump and link |
| JALR | Jump and link register |

**Result:** Successfully analyzed the RV32I assembly instructions generated by the compiler.

![Assembly Operations](screenshots/07_Assembly_Operations.png)

---

## Practical 8: Memory Allocation

**Objective:** Understand program memory organization using ELF sections and the linker map.

**Commands:**
```bash
riscv64-unknown-elf-readelf -S picorv32_sum.elf
riscv64-unknown-elf-nm -n picorv32_sum.elf
cat picorv32_sum.map
```

**Memory Layout:**

| Memory Detail | Value |
|---|---|
| RAM Origin | 0x00000000 |
| RAM Size | 4 MB |
| Program Entry | 0x00000000 |
| Main Function | 0x00000014 |
| Stack Top | 0x00400000 |
| Text Section | 104 bytes |
| Data Section | 0 bytes |
| BSS Section | 0 bytes |

**Result:** Successfully analyzed program sections, memory allocation, linker symbols, and stack organization.

![Memory Allocation](screenshots/08_Memory_Allocation.png)

---

## Practical 9: RV32I C Compilation

**Objective:** Compile a C program for the 32-bit RISC-V architecture and verify its ELF attributes.

**Compilation Configuration:**
- Architecture: RV32I
- ABI: ILP32
- Compiler: RISC-V GCC
- Executable format: ELF32
- Endianness: Little-endian

**Commands:**
```bash
riscv64-unknown-elf-readelf -h picorv32_sum.elf
riscv64-unknown-elf-readelf -A picorv32_sum.elf
```

**Result:** Verified the ELF32 executable format and RV32I architecture attribute.

![RV32I Compilation](screenshots/09_RV32_C_Compilation.png)

---

## Practical 10: C Program Execution on PicoRV32

**Objective:** Execute actual compiled C firmware on the PicoRV32 processor and verify its output.

**Implementation:**
- Compiled the C program into RV32I machine code.
- Loaded the firmware into the Verilog testbench memory.
- Executed the machine instructions using the PicoRV32 processor.
- Captured the result through the memory-mapped output address.
- Compared the actual result with the expected value.

**Final Verification:**
```text
PicoRV32 CPU Verification
Result address : 0x10000000
CPU result     : 45
Expected result: 45
STATUS: PASS
```

**Result:** The PicoRV32 processor successfully executed the compiled C firmware and generated the expected result of 45.

![C Program CPU Verification](screenshots/10_C_Program_CPU_Verification.png)

---

## Important Technical Note

The available Spike proxy kernel was a 64-bit RISC-V executable. Therefore, the Spike demonstrations used RV64IMAC.

The separate PicoRV32 firmware was compiled and verified using RV32I with the ILP32 ABI. The final processor simulation executed the actual compiled C firmware rather than hardcoded instructions.

## Overall Conclusion

Day 2 successfully demonstrated RISC-V ABI concepts, assembly instruction analysis, integer register organization, memory allocation, cross-compilation, and RTL-based processor verification.

The final PicoRV32 simulation successfully executed the compiled C firmware and verified the expected output of 45.

**Workshop:** VSDIAT RISC-V Workshop  
**Day:** 2  
**Final Result:** All ten practical exercises completed successfully.

