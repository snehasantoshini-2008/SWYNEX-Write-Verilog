
# SWYNEX Task 02: Verilog Implementation

This repository contains the Verilog design, testbench, and simulation results developed for Task 02 (*Write Verilog*). The project implements a digital controller and verifies its behaviour under different input conditions.

## Files Included

* `controller_logic.v` — Verilog design file containing the digital controller module (`controller_logic`).
* `controller_logic_tb.v` — Testbench used to check normal operation, reset functionality, and unknown input conditions.
* `simulation_output.txt` — Captured simulation log showing the test cases and their corresponding output values.

## Tools & Simulation Environment

* **Platform:** EDA Playground
* **HDL:** SystemVerilog / Verilog
* **Simulator:** Icarus Verilog 12.0
* **Compile Options:** `-Wall -g2012`
* **Waveform Output:** VCD file (`dump.vcd`), viewed using EPWave.

## Design Details & Working Principle

* **Module Name:** `controller_logic`
* **Input Ports:** `clk`, `a`, `b`, `e`, `r`
* **Output Port:** `out`
* **Clock Operation:** The output is updated on the positive edge of the clock (`posedge clk`).
* **Reset Operation:** An active-high synchronous reset is used. When `r = 1`, the output is assigned `0`.
* **Output Condition:** When reset is inactive (`r = 0`), the output is determined by the expression `(~r) & e & a & b`.
* **Unknown Input Handling:** If an input contains an unknown value (`1'bx`), the unknown state can propagate to the output through the logic expression.

## Test Cases & Verification

1. **Inactive Condition (T01):** Checked the controller with reset and enable both set to 0. The output was verified as `0`.
2. **Active Condition (T02):** Applied active inputs with reset disabled (`r=0, e=1, a=1, b=1`). The output was verified as `1`.
3. **Reset Condition (T03):** Applied reset while all other control inputs were active. The reset successfully forced the output to `0`.
4. **Unknown Input Condition (T04):** Applied an unknown value (`1'bx`) to input `b` while the other inputs were active. The output was observed as `x`.

**Simulation Result:** All four test cases produced the expected outputs (4/4).

## Conclusion

The digital controller was successfully implemented and simulated using Icarus Verilog. The testbench verified the normal operating conditions, reset priority, and propagation of unknown input values.
