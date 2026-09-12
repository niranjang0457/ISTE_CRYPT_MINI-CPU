# 8-Bit Mini CPU (Quartus & ModelSim Setup)

An 8-bit custom microprocessor designed in Verilog HDL. Features a 16-bit Instruction Set Architecture (ISA), 14 general-purpose registers, ALU operations (arithmetic, logic, bitwise, carry flag generation), and an embedded instruction memory.

## Project Files

- `cpu_top.qpf` - Quartus Prime Project file
- `cpu_top.qsf` - Quartus Settings file
- `cpu_top.v` - Top-level CPU Motherboard module
- `alu.v` - 8-bit Arithmetic Logic Unit
- `control_unit.v` - Opcode decoder & control signal generator
- `register_file.v` - 14 x 8-bit Register File Matrix
- `instruction_memory.v` - ROM Module with initial program instructions
- `defines.vh` - Opcode definitions & constants
- `tb_cpu_top.v` - Verification Testbench

## Running in Quartus Prime

1. Open **Quartus Prime** -> **File -> Open Project** -> `cpu_top.qpf`.
2. Click **Start Compilation** (`Ctrl+L`).
3. Click **Tools -> Run Simulation Tool -> RTL Simulation** to launch ModelSim/Questa simulation and waveforms.
