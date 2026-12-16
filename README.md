# Adder Architectures Using Verilog HDL

A digital-design project exploring four adder architectures using Verilog HDL and Xilinx Vivado.

The project began with a conventional Ripple Carry Adder and progressed to architectures that use faster carry-generation techniques.

## Architectures implemented

The designs were developed in this order:

1. **Ripple Carry Adder (RCA)** — the baseline architecture. Each bit's carry-out feeds the next bit.
2. **Carry Lookahead Adder (CLA)** — uses Generate and Propagate terms to calculate carries without waiting for a carry to ripple through every bit.
3. **Brent–Kung Adder** — a parallel-prefix architecture that combines Generate and Propagate terms in an up-sweep and down-sweep tree.
4. **Kogge–Stone Adder** — a parallel-prefix architecture that computes group Generate and Propagate terms across multiple prefix stages.

## Concepts explored

- Binary addition and carry generation
- Generate and Propagate signals
- Carry lookahead logic
- Parallel-prefix computation
- RTL design and functional simulation
- Reading timing waveforms in Vivado

## Tools

- Verilog HDL
- Xilinx Vivado 2026.2

## Repository structure

```text
.
├── basic_logic_gates.xpr       # Vivado project file, if included
├── basic_logic_gates.srcs/     # RTL and testbench source files
├── Schematics/                 # Exported RTL schematic images
├── Waveforms/                  # Simulation waveform screenshots
├── Waveform_Configs/           # Vivado .wcfg files
├── Synthesis/                  # Synthesis and timing reports
├── README.md
└── .gitignore
```

Folder names may differ slightly depending on how the Vivado project was organized.

## Simulation

Each adder should have a corresponding testbench that applies input vectors and checks the Sum and carry outputs. The `Waveforms/` folder contains screenshots for viewing the simulation results. The `Waveform_Configs/` folder contains `.wcfg` files that preserve the waveform viewer's signal arrangement and display settings.

A `.wcfg` file is a waveform display configuration; it is not the simulation database (`.wdb`) or the Verilog testbench.

## Synthesis and comparison

Synthesis and timing reports will be added after the four designs have been synthesized.

For a meaningful comparison, synthesize all architectures using the same operand width, target FPGA part, constraints, and Vivado settings. Compare resource utilization and timing only when the conditions are consistent.

## Project status

- [x] Ripple Carry Adder RTL
- [x] Carry Lookahead Adder RTL
- [x] Brent–Kung Adder RTL
- [x] Kogge–Stone Adder RTL
- [ ] Verify all four designs with their testbenches
- [ ] Confirm that all four designs use the same operand width
- [ ] Complete synthesis and timing analysis
- [ ] Add a results comparison

## Author

Someshwar Trivedi

## License

This repository currently has no license specified. If you want others to reuse or modify the code, add an appropriate license file.
