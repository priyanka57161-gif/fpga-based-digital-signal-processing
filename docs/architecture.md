# FPGA-Based Digital Signal Processing System

## 1. Project Overview

This project implements a digital signal processing (DSP) pipeline using Verilog HDL.

The system generates a digital sine waveform, injects controlled noise, and applies a Finite Impulse Response (FIR) low-pass filter to produce a filtered digital output.

The design is verified using Icarus Verilog simulation and automated GitHub Actions workflows.

## 2. System Architecture

```text
       Clock and Reset
             |
             v
    +-------------------+
    |  Signal Generator |
    |  16-bit Sine Wave |
    +-------------------+
             |
             v
    +-------------------+
    |    Noise Adder    |
    | Noise + Saturation|
    +-------------------+
             |
             v
    +-------------------+
    |   FIR Low-Pass    |
    |      Filter       |
    +-------------------+
             |
             v
    +-------------------+
    |  Filtered Output  |
    +-------------------+
```

## 3. RTL Modules

| Module | Description |
|---|---|
| signal_generator.v | Generates 16-bit digital sine samples |
| noise_adder.v | Adds signed noise and applies saturation |
| fir_filter.v | Implements a 5-tap FIR low-pass filter |
| dsp_top.v | Integrates all DSP modules |

## 4. FIR Filter Design

The FIR filter uses five coefficients:

```text
h[n] = [1, 2, 2, 2, 1] / 8
```

The output is calculated as:

```text
y[n] = (x[n] + 2x[n-1] + 2x[n-2]
        + 2x[n-3] + x[n-4]) / 8
```

The filter uses a shift-and-add implementation to perform the weighted sum.

## 5. Noise Injection

The noise adder performs signed 16-bit addition.

Output saturation prevents overflow:

- Maximum output: +32767
- Minimum output: -32768

## 6. Verification Strategy

The project includes three simulation testbenches:

- `tb_dsp_top.v` – Complete DSP system verification.
- `tb_fir_filter.v` – FIR impulse response verification.
- `tb_noise_adder.v` – Signed addition and saturation verification.

## 7. Simulation Tools

- Verilog HDL
- Icarus Verilog
- GTKWave (for VCD waveform inspection)
- GitHub Actions

## 8. Continuous Integration

GitHub Actions automatically:

1. Installs Icarus Verilog.
2. Compiles the complete DSP design.
3. Runs the top-level simulation.
4. Runs the FIR filter testbench.
5. Runs the noise adder testbench.
6. Uploads the simulation waveform as a downloadable artifact.

## 9. Repository Structure

```text
fpga-based-digital-signal-processing/
|
|-- rtl/
|   |-- signal_generator.v
|   |-- noise_adder.v
|   |-- fir_filter.v
|   |-- dsp_top.v
|
|-- tb/
|   |-- tb_dsp_top.v
|   |-- tb_fir_filter.v
|   |-- tb_noise_adder.v
|
|-- docs/
|   |-- architecture.md
|
|-- .github/
|   |-- workflows/
|       |-- dsp-simulation.yml
|
|-- README.md
```

## 10. Project Scope

This is an RTL-based digital signal processing simulation project.

The design has been verified through automated Verilog simulation. FPGA board implementation and physical hardware testing are not claimed.

## 11. Learning Outcomes

- Digital signal generation using Verilog.
- FIR filter RTL design.
- Signed arithmetic and saturation logic.
- RTL integration and simulation.
- Functional verification using testbenches.
- Automated hardware-design CI workflows.
