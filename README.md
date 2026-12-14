# RF Lab

A personal RF engineering lab for exploring software-defined radio, spectrum analysis, antenna characterization, and wireless signal processing.

## First experiment

[Compare two spectrum estimates](experiments/01-spectrum-estimation/README.md) using a simulated tone in noise. The goal is to see how averaging changes the noise floor's variability and how segment length affects frequency resolution. No radio hardware is required.

## Lab notebook

| Location | What belongs here |
| --- | --- |
| [experiments](experiments/) | One numbered folder per experiment, with its scripts, notes and figures |
| [src](src/) | MATLAB and Python functions shared across experiments |
| [hardware](hardware/) | Equipment inventory and receiver configurations |
| [data](data/) | Capture metadata and instructions for reproducing measurements |

## Planned measurements

1. Compare a simulated spectrum with a recording from an SDR.
2. Measure how receiver gain affects the observed noise floor and clipping.
3. Compare antennas using the same receiver settings, location and signal source.

The lab is in setup. No hardware measurements have been collected in this repository yet.
