# ALU and Register File Datapath Design

## Overview
This project implements a simple RTL datapath system using Verilog.

The design includes:
- 32-bit ALU
- 8x32 Register File
- Datapath Top Module
- Testbenches
- GTKWave simulation

---

## Features

### ALU Operations
- ADD
- SUB
- AND
- OR
- XOR
- Shift Left
- Shift Right
- Set Less Than (SLT)

### Register File
- 8 registers
- 32-bit width
- Dual read ports
- Synchronous write
- Reset support

---

## Project Structure

```text
alu-register-system/
├── rtl/
├── testbench/
├── waveforms/
├── diagrams/
└── README.md
```

---

## Simulation Flow

### Compile

```bash
iverilog -o datapath_sim testbench/datapath_top_tb.v rtl/datapath_top.v rtl/register_file.v rtl/alu.v
```

### Run Simulation

```bash
vvp datapath_sim
```

### Open GTKWave

```bash
gtkwave waveforms/datapath_top.vcd
```

---

## Tools Used
- Verilog
- Icarus Verilog
- GTKWave
- VS Code

---

## Author
Harsha