# UART Transmitter – Simulation Results

## Project Details

**Project:** 8-Bit UART Transmitter

**HDL:** Verilog

**Modelling:** Behavioral Modelling

**Simulator:** Icarus Verilog

**Waveform Viewer:** EPWave

## Test Cases

| Test | Input Data | Description |
|---|---|---|
| 1 | 01000001 | ASCII character A |
| 2 | 10100101 | Second test pattern |

## Expected UART Frame

Each transmission contains:

- One LOW start bit
- Eight data bits (LSB first)
- One HIGH stop bit

## Signals Observed

- `clk` – Clock signal
- `reset` – Reset signal
- `start` – Transmission request
- `data_in` – 8-bit input
- `tx` – Serial output
- `busy` – Transmission status
- `done` – Transmission completion

## Simulation Evidence

The actual EPWave waveform screenshot will be added after running the Verilog design and testbench in EDA Playground.

