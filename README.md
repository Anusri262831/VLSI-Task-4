Task 04 – Document Timing and Results

1. Project Overview
This task focuses on documenting the simulation timing and results of a Digital Controller using Verilog HDL.

The objective is to observe input and output waveforms, document timing assumptions, and validate the simulation results.

2. Design Description
The Digital Controller is a combinational logic circuit with four inputs and one output.

Inputs:
- Reset
- Enable
- A
- B

Output:
- Y

Boolean Expression:
verilog
assign y = (~reset) & enable & a & b;

The output becomes HIGH only when reset is LOW and all other inputs are HIGH.

3. Tools Used
- EDA Playground
- SystemVerilog
- Icarus Verilog
- EPWave

4. Simulation Timing
The testbench uses the following timing configuration:

verilog
`timescale 1ns / 1ps


- Time unit: 1 ns
- Time precision: 1 ps
- Delay between test vectors: 10 ns
- Total simulation duration: 190 ns

| Test Section | Duration |
|---|---:|
| 16 Truth Table Combinations | 160 ns |
| Normal Validation | 10 ns |
| Missing Input Validation | 10 ns |
| Constraint Violation | 10 ns |
| Total | 190 ns |

These values represent the testbench simulation schedule, not physical hardware timing measurements.

5. Validation Cases

Three validation cases are included:

| Test Case | Expected Output |
|---|---|
| Normal Input | 1 |
| Missing Input (a = Z) | X |
| Constraint Violation (reset = X) | X |

Observed results and PASS/FAIL status must be updated based on the actual simulation output.

6. Waveform Analysis
The waveform is used to observe:
- Reset signal
- Enable signal
- Input A
- Input B
- Output Y
- Simulation time intervals

The waveform evidence should be captured using EPWave.

7. Assumptions and Limitations
- The project uses synthetic practice data.
- The controller is a combinational circuit.
- No clock signal is required.
- Each test vector is held for 10 ns.
- Functional simulation does not represent physical timing signoff.
- Validation results must be supported by simulation evidence.

8. Conclusion
This task documents the simulation timing and functional results of the Digital Controller. Waveform analysis and validation cases help demonstrate the expected behavior of the design.

