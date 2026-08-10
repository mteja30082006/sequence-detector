1011 Sequence Detector using Verilog HDL

📌 Introduction

A Sequence Detector is a sequential circuit that detects a specific sequence of bits in a serial input stream.

This project implements a 1011 sequence detector using a Finite State Machine (FSM) in Verilog HDL.

The detector uses overlapping detection, meaning that a new sequence can begin before the previous sequence has completely ended.

🎯 Objectives

- Design a 1011 sequence detector.
- Implement the design using a Finite State Machine.
- Detect the sequence "1011" from a serial input.
- Support overlapping sequences.
- Create a Verilog testbench.
- Verify the design using simulation.

⚙️ Working Principle

The circuit receives one input bit on every rising edge of the clock.

The FSM moves between states depending on the input.

States

State| Description
S0| No matching bits
S1| Detected "1"
S2| Detected "10"
S3| Detected "101"
S4| Detected "1011"

When the complete sequence "1011" is detected, the output "detected" becomes "1".

🔄 State Transition

The basic state progression is:

S0 → S1 → S2 → S3 → S4
     1     0     1     1

After detecting "1011", the FSM returns to a suitable state so that overlapping sequences can also be detected.

For example:

Input:
1011011

Detected:
   1     1

The first "1011" occurs in the first four bits, and another "1011" can be detected using overlapping bits.

📋 Example

For the input sequence:

1101011011

The detector examines the input one bit at a time and generates a pulse whenever "1011" is detected.

🛠️ Tools Required

- Verilog HDL
- Icarus Verilog / ModelSim / Vivado
- GTKWave
- GitHub

📂 Files

"sequence_detector.v"

Contains the FSM implementation of the 1011 sequence detector.

"sequence_detector_tb.v"

Contains the testbench that applies different input sequences to the detector.

"simulation/simulation_output.txt"

Contains the expected simulation results.

▶️ Simulation

Using Icarus Verilog:

iverilog -o sequence_sim sequence_detector.v sequence_detector_tb.v

Run the simulation:

vvp sequence_sim

The testbench generates a waveform file:

sequence_detector.vcd

Open it using GTKWave:

gtkwave sequence_detector.vcd

📊 Expected Result

Whenever the input sequence "1011" is detected:

detected = 1

Otherwise:

detected = 0

✅ Conclusion

The 1011 sequence detector was successfully designed using a Finite State Machine in Verilog HDL. The testbench verifies the detection of the required sequence, including overlapping occurrences.

👩‍💻 Author

Digital Logic Design Project – 1011 Sequence Detector 
