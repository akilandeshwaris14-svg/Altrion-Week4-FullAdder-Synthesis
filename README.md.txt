Week 4: Full Adder RTL Design and Synthesis

Objective

To design and verify a 1-bit Full Adder using Verilog HDL and perform logic synthesis using Yosys.

Design

A Full Adder adds three 1-bit inputs: A, B, and Carry In (Cin).

Boolean Equations

- Sum = A XOR B XOR Cin
- Carry Out = (A AND B) OR (A AND Cin) OR (B AND Cin)

Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- Graphviz

Project Files

- design.sv – Full Adder RTL design
- testbench.sv – Testbench for all 8 input combinations
- waveform.png – Simulation waveform
- schematic.png – Synthesized logic schematic
- synthesis_report.txt – Yosys synthesis statistics
- dump.vcd – Simulation waveform data

Verification Results

All 8 input combinations were tested successfully.

Simulation Result: PASS

Synthesis Results

The design was synthesized successfully using Yosys.
The synthesis report and schematic were generated.

Learning Outcomes

- Learned Full Adder RTL design using Verilog.
- Verified all 8 input combinations using a testbench.
- Viewed simulation waveforms using GTKWave.
- Learned the basics of logic synthesis using Yosys.
- Analyzed the synthesized schematic and cell statistics.