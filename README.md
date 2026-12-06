# 8-Bit ALU ASIC Design using SCL CP8D 0.8 µm CMOS

## Project Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL, targeting the SCL CP8D 0.8 µm CMOS technology.

The ALU performs eight arithmetic and logical operations based on a 3-bit opcode. The design was synthesized using Yosys and implemented through an OpenLane-based ASIC design flow.

The generated GDSII layout was evaluated using the SCL physical verification runsets.

## Design Specifications

| Parameter | Description |
|---|---|
| Design | 8-Bit ALU |
| Hardware Description Language | Verilog HDL |
| Data Width | 8 Bits |
| Opcode Width | 3 Bits |
| Technology | SCL CP8D 0.8 µm CMOS |
| Synthesis | Yosys |
| Physical Design Flow | OpenLane |
| Layout and Verification | KLayout |

## Supported ALU Operations

| Opcode | Operation | Function |
|---|---|---|
| 000 | Addition | A + B |
| 001 | Subtraction | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | Left Shift | A << 1 |
| 111 | Right Shift | A >> 1 |

## Project Directory Structure

```text
8-bit-ALU-ASIC-SCL-CP8D/
│
├── RTL/
│   └── alu8.v
│
├── TESTBENCH/
│   └── alu8_tb.v
│
├── SIMULATION/
│   └── alu8_tb.vcd
│
├── GDSII/
│   └── OS0031_alu8_04122026_v0.gds
## Complete Chip Layout

![8-bit ALU Complete Chip Layout](ALU_Complete_Chip_Layout.png)
## Complete Chip Layout
│## Complete Chip Layout


└── PHYSICAL_VERIFICATION/
    ├── OS0031_alu8_04122026_v0_drc.txt
    └── OS0031.lvsdb
```

## Simulation Results

The Verilog RTL was simulated using Icarus Verilog.

- Total test cases: 10
- Passed test cases: 10
- Failed test cases: 0

**Simulation Status: PASS**

The waveform generated during simulation is available in the `SIMULATION` directory and can be viewed using GTKWave.

## Physical Verification

The generated GDSII layout was checked using the SCL CP8D KLayout verification runsets.

### DRC – Design Rule Check

- Result: PASS
- No violation markers were recorded in the supplied DRC report.

### LVS – Layout Versus Schematic

- Result: PASS
- The reference and extracted netlists matched.

## GDSII Layout

The generated GDSII file is available in the `GDSII` directory.

**File:** `OS0031_alu8_04122026_v0.gds`

## Tools and Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- OpenLane
- OpenROAD
- KLayout
- SCL CP8D 0.8 µm CMOS PDK

## Learning Outcomes

- RTL design of an 8-bit ALU.
- Functional verification using Verilog testbenches.
- Logic synthesis using Yosys.
- ASIC physical design flow exploration.
- GDSII layout inspection.
- DRC and LVS physical verification.

## Author

**Tharun D.**

B.E. Electronics Engineering  
VLSI Design and Technology  
K.S. Rangasamy College of Technology

---

*This repository documents the RTL implementation, simulation evidence, generated layout, and physical verification results of an 8-bit ALU ASIC design.*
