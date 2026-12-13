# 32-bit ALU Design Using Verilog HDL

## Overview

This project implements a 32-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU supports arithmetic, logical, and shift operations with status flag generation.

The design follows a modular architecture, with separate modules for arithmetic operations, logical operations, and shifting. A top-level module combines these units and selects the required output based on a 4-bit control signal.

The project was implemented using Verilog-2001 and synthesized using Intel Quartus Prime Lite Edition 25.1.

## Features

- 32-bit input operands.
- 4-bit ALU operation selector.
- 13 supported operations.
- Modular RTL architecture.
- Carry, Zero, Overflow, and Negative flags.
- Self-checking Verilog testbench.
- Functional simulation using QuestaSim.
- FPGA synthesis using Quartus Prime.

## Architecture

The design consists of four RTL modules.

| Module | Description |
|---|---|
| `alu_32bit.v` | Top-level module responsible for operation selection and flag generation |
| `alu_arithmetic.v` | Implements ADD, SUB, INC, and DEC |
| `alu_logic.v` | Implements AND, OR, XOR, NOT, NAND, and NOR |
| `alu_shifter.v` | Implements SLL, SRL, and SRA |

The three functional units operate independently. The top-level module selects the appropriate result based on `ALU_Control`.

## Supported Operations

| ALU Control | Operation | Function |
|---|---|---|
| `0000` | ADD | A + B |
| `0001` | SUB | A - B |
| `0010` | INC | A + 1 |
| `0011` | DEC | A - 1 |
| `0100` | AND | A & B |
| `0101` | OR | A \| B |
| `0110` | XOR | A ^ B |
| `0111` | NOT | ~A |
| `1000` | NAND | ~(A & B) |
| `1001` | NOR | ~(A \| B) |
| `1010` | SLL | Logical left shift |
| `1011` | SRL | Logical right shift |
| `1100` | SRA | Arithmetic right shift |
| `1101` | Reserved | No operation |
| `1110` | Reserved | No operation |
| `1111` | Reserved | No operation |

For shift operations, the shift amount is taken from the lower five bits of operand B (`B[4:0]`).

## Status Flags

The ALU generates four status flags.

| Flag | Description |
|---|---|
| Carry | Indicates arithmetic carry or the last bit shifted out |
| Zero | Set when the output result is zero |
| Overflow | Indicates signed arithmetic overflow |
| Negative | Represents the most significant bit of the result |

**Carry convention:** For subtraction and decrement, Carry = 1 indicates that no borrow occurred.

For logical operations, Carry and Overflow are zero. For shift operations, Overflow is zero. Reserved operation codes produce zero for the result and all flags.

## Simulation

The design was simulated using QuestaSim.

The self-checking testbench verifies 27 test cases covering:

- Addition and subtraction.
- Increment and decrement.
- Arithmetic overflow and carry conditions.
- Logical operations.
- Left and right shifts.
- Arithmetic right shift.
- Zero shift amount.
- Maximum shift amount.
- Reserved operation codes.

### Running the simulation

Open a terminal in the project root and execute:

```bash
mkdir -p sim/work

vlib sim/work

vlog -work sim/work \
rtl/alu_32bit.v \
rtl/alu_arithmetic.v \
rtl/alu_logic.v \
rtl/alu_shifter.v \
tb/tb_alu_32bit.v

vsim -c -work sim/work tb_alu_32bit -do "run -all; quit -f"
```

The testbench displays individual test results and a final simulation summary.

## Synthesis

The design was synthesized using Intel Quartus Prime Lite Edition 25.1.

**Target FPGA:** EP4CE6F17C6  
**FPGA Family:** Cyclone IV E

### Resource Utilization

| Resource | Utilization |
|---|---:|
| Total logic elements | 819 / 6,272 |
| Logic element utilization | 13% |
| Combinational functions | 819 |
| Dedicated logic registers | 0 |
| Total pins | 104 / 180 |
| Memory bits | 0 |
| Embedded multipliers | 0 |

Both Analysis & Synthesis and Fitter compilation completed successfully.

The design is combinational and does not contain a clocked datapath. Therefore, no clock-based Fmax result is claimed.

## Project Structure

```text
ALU_32_bit_Design/
│
├── rtl/
│   ├── alu_32bit.v
│   ├── alu_arithmetic.v
│   ├── alu_logic.v
│   └── alu_shifter.v
│
├── tb/
│   └── tb_alu_32bit.v
│
├── sim/                  # QuestaSim simulation workspace
│
├── synth/
│   ├── alu_32bit.qpf
│   └── alu_32bit.qsf
│
├── results/
│   ├── simulation/
│   │   ├── waveform.png
│   │   └── self_checking_output.png
│   │

│   └── synthesis/
│       ├── synthesis_overview.png
│       ├── full_synthesis_view.png
│       └── Quartus reports and summaries
│
├── .gitignore
└── README.md
```

## Tools Used

- Verilog HDL
- QuestaSim
- Intel Quartus Prime Lite Edition 25.1
- Linux / Ubuntu

## Future Improvements

- Develop a dedicated verification environment using SystemVerilog.
- Add constrained-random testing and functional coverage.
- Explore timing optimization and alternative ALU architectures.
- Compare synthesis results for different FPGA targets.

## Author

**Thabesvara A**

Electronics and Communication Engineering  
Interest: Digital Design and VLSI Design Verification
