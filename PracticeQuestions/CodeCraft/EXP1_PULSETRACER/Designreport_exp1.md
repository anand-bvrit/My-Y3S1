# Experiment 1 — Pulse Tracer

**Author:** K.Ananda Kumar 
**Date:** 2025-08-10  
**Toolchain:** VS Code, Icarus Verilog / EDAPlayground, GTKWave

---

## Objective
To design and verify a Pulse Tracer circuit that detects a valid rising edge from a noisy digital input by using a debounce filter.

---

## Theory
A Pulse Tracer is used to ensure only stable transitions are detected as pulses.  
Here, a shift-register-based debounce filter ensures the input must be stable for `FILTER_LEN` cycles before registering as high. A rising edge detection generates a one-clock pulse.

---

## Design Details
- **Module:** `PulseTracer`
- **Parameters:**
  - `FILTER_LEN` — Number of stable cycles required to consider input valid
- **Inputs:**
  - `clk` — System clock
  - `rst_n` — Active-low reset
  - `noisy_in` — Input signal with potential glitches
- **Output:**
  - `pulse_out` — One-clock cycle output pulse on valid rising edge

---

## File Structure
- `Design/PulseTracer.v` — Verilog design
- `TB/tb_PulseTracer.v` — Testbench
- `Sim/sample.vcd` — Simulation waveform data
- `Sim/sample.png` — Waveform screenshot

---

## Simulation & Observations
Waveform showing debounce and single pulse detection:

![Waveform](Sim/sample.png)

---

## Test Cases
| Test Case | Description | Expected Result |
|-----------|-------------|-----------------|
| TC1 | Short glitch < FILTER_LEN | No pulse |
| TC2 | Stable high for FILTER_LEN | 1 pulse |
| TC3 | Alternating glitches | No pulse |
| TC4 | Two valid pulses with low separation | Two pulses |
| TC5 | Long high hold | Only 1 pulse |
| TC6 | Glitch during FILTER_LEN build-up | 1 pulse after stable high |
| TC7 | Random noise + valid pulse | 1 pulse |

---

## Conclusion
The design successfully filters out short glitches and detects valid pulses only when the input signal is stable for the defined `FILTER_LEN`. All test cases passed as expected.
