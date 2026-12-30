# FPGA-Based Digital Signal Processing System

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![CI](https://img.shields.io/badge/GitHub%20Actions-Passing-brightgreen)
![Domain](https://img.shields.io/badge/Domain-Digital%20Signal%20Processing-orange)

## Overview

An RTL-based Digital Signal Processing system developed using Verilog HDL.

The project implements a digital signal generation and processing pipeline that generates a sine waveform, introduces controlled noise, and applies a Finite Impulse Response (FIR) low-pass filter to produce a filtered output.

The design includes modular RTL development, functional testbenches, waveform generation, and automated simulation using GitHub Actions.

## Key Features

- 16-bit digital sine waveform generation.
- Controlled signed noise injection.
- Positive and negative output saturation.
- 5-tap FIR low-pass filter.
- Modular RTL architecture.
- Top-level system integration.
- Functional verification using Verilog testbenches.
- VCD waveform generation.
- Automated simulation CI with GitHub Actions.

## System Architecture

```text
       Clock / Reset
             |
             v
    +-------------------+
    |  Signal Generator |
    +-------------------+
             |
             v
    +-------------------+
    |    Noise Adder    |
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

## FIR Filter

The design implements a 5-tap FIR low-pass filter with the following normalized coefficients:

```text
[1, 2, 2, 2, 1] / 8
```

The filter uses signed arithmetic and shift-based coefficient multiplication.

## Technology Stack

| Technology | Application |
|---|---|
| Verilog HDL | RTL design |
| Icarus Verilog | Compilation and simulation |
| GTKWave | Waveform inspection |
| GitHub Actions | Automated verification |
| VCD | Simulation waveform format |

## Project Structure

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

## Verification

Three testbenches are included:

1. **DSP System Test:** Verifies the integrated signal processing pipeline.
2. **FIR Filter Test:** Checks the expected impulse response.
3. **Noise Adder Test:** Verifies signed arithmetic and saturation limits.

### Automated CI

GitHub Actions performs:

- RTL compilation.
- Complete DSP system simulation.
- FIR impulse response verification.
- Noise adder verification.
- VCD waveform artifact generation and upload.

The latest reported GitHub Actions run completed successfully.

## How to Run

Install Icarus Verilog and clone the repository:

```bash
git clone https://github.com/priyanka57161-gif/fpga-based-digital-signal-processing.git

cd fpga-based-digital-signal-processing
```

Compile and run the complete DSP testbench:

```bash
iverilog -g2012 -Wall -s tb_dsp_top \
-o dsp_sim rtl/*.v tb/tb_dsp_top.v

vvp dsp_sim
```

Run the FIR testbench:

```bash
iverilog -g2012 -Wall -s tb_fir_filter \
-o fir_sim rtl/fir_filter.v tb/tb_fir_filter.v

vvp fir_sim
```

Run the noise adder testbench:

```bash
iverilog -g2012 -Wall -s tb_noise_adder \
-o noise_sim rtl/noise_adder.v tb/tb_noise_adder.v

vvp noise_sim
```

Open the generated waveform using GTKWave:

```bash
gtkwave dsp_waveform.vcd
```

## Learning Outcomes

- Digital signal processing fundamentals.
- Verilog RTL design and integration.
- FIR filter implementation.
- Signed arithmetic and saturation logic.
- Functional verification and testbench development.
- Simulation waveform analysis.
- Hardware design automation using GitHub Actions.

## Project Scope

This project has been developed and verified through RTL simulation using Icarus Verilog.

FPGA board deployment, physical hardware validation, and real-world signal measurements have not been performed.

## Author

**Priyanka Erla**

GitHub: [priyanka57161-gif](https://github.com/priyanka57161-gif)
