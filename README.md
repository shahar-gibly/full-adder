# Full Adder in Verilog

This project implements a **1-bit Full Adder** in Verilog and verifies it using a testbench.

## 📘 Project Structure
- `design.v` – Verilog module implementing the full adder.
- `tb.v` – Testbench that applies all possible input combinations and displays the results.
- `waves.vcd` – Waveform file generated for GTKWave (after simulation).

## ⚙️ Full Adder Logic
A Full Adder adds three 1-bit inputs: `a`, `b`, and `carry_in`.  
It produces two outputs:
- `sum` = a ⊕ b ⊕ carry_in  
- `carry_out` = (a & b) | (carry_in & (a ⊕ b))

## ▶️ How to Run

### 1. Compile
Use **Icarus Verilog** (`iverilog`) to compile:
```bash
iverilog -o sim.out design.v tb.v

### 2. Run Simulation
```bash
vvp sim.out

### 3. View Waveforms (optional)
Open the `waves.vcd` file in GTKWave:
```bash
gtkwave waves.vcd

### 4. Expected Output
 t | a b cin | sum cout
------------------------
10 | 0 0  0  |  0    0
20 | 0 1  0  |  1    0
30 | 1 0  0  |  1    0
40 | 1 1  0  |  0    1
50 | 0 0  1  |  1    0
60 | 0 1  1  |  0    1
70 | 1 0  1  |  0    1
80 | 1 1  1  |  1    1

## 🛠️ Tools Used
- [Icarus Verilog](http://iverilog.icarus.com/) for compilation & simulation  
- [GTKWave](http://gtkwave.sourceforge.net/) for waveform visualization
