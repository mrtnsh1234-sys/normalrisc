# NormalRISC – RV32I Single-Cycle CPU in Verilog

A single-cycle 32-bit RISC-V (RV32I) processor written in Verilog HDL and simulated in Xilinx Vivado.

## Modules

| File | Module | Purpose |
|------|--------|---------|
| `top.v` | `rv32i_cpu` | Top-level CPU connecting all blocks |
| `pc.v` | `pc` | Program counter |
| `im.v` | `instruction_memory` | Instruction memory (256 words, test program preloaded) |
| `cu.v` | `control_unit` | Main control unit |
| `alu_control.v` | `alu_control` | ALU operation select |
| `alu.v` | `alu` | Arithmetic and logic unit |
| `register_file.v` | `register_file` | 32 x 32-bit register file |
| `imm_gen.v` | `imm_gen` | Immediate generator |
| `datamemory.v` | `data_memory` | Data memory (load/store) |
| `bad.v` | `branch_adder` | Branch target adder |

Testbenches are in `normalrisc/normalrisc.srcs/sim_1/new/`. The top-level testbench is `tbtop.v` (`rv32i_cpu_tb`).

## Getting started

1. Install Xilinx Vivado.
2. Open `normalrisc/normalrisc.xpr`.
3. Run **Simulation > Run Behavioral Simulation**.
4. Select a testbench (for example `rv32i_cpu_tb`) as the simulation top module.

Target part in the project: `xc7a200tfbg676-2`.

## Project status

College project, Phase I. More instructions and a verification plan are planned.
