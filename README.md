# SKY130 MOSFET Characterization

## Overview

Characterization of NMOS and PMOS transistors using the open-source SKY130 130 nm PDK. This project explores fundamental MOSFET behaviour and establishes a foundation for analog IC design and comparator development.

## Tools Used

- IIC-OSIC-TOOLS — Analog IC design environment
- Xschem — Schematic design
- Ngspice — Circuit simulation
- SKY130 PDK — Transistor models
- Docker and WSL2 — Linux design environment

## Simulation Conditions

- Process corner: TT
- Temperature: 27°C
- Supply voltage: 1.8 V
- Baseline width: 1 µm
- Baseline length: 0.15 µm

## 1. NMOS Transfer Characteristics

![NMOS Transfer](results/nmos_transfer.svg)

Drain current increases with gate-to-source voltage. Threshold voltage was extracted using the constant-current method.

## 2. NMOS Output Characteristics

![NMOS Output](results/nmos_output.svg)

The output characteristics demonstrate the cutoff, triode and saturation regions of operation.

## 3. Transconductance

![NMOS Transconductance](results/nmos_gm.svg)

Transconductance was obtained through numerical differentiation of drain current with respect to gate voltage.

## 4. Output Conductance

![NMOS Output Conductance](results/nmos_gds.svg)

Output conductance decreases as the transistor enters saturation, resulting in higher output resistance.

The extracted output resistance was 26.49 kΩ at VGS = 1.2 V and VDS = 1 V.

## 5. Effect of Transistor Width

Transistor widths of 1, 2, 4 and 8 µm were compared while maintaining a constant channel length of 0.15 µm.

![Width Comparison](results/width_comparison.svg)

![Width Transconductance](results/width_gm.svg)

Both drain current and transconductance increase approximately proportionally with transistor width at fixed bias voltages.

## 6. PMOS Characterization

![PMOS Transfer](results/pmos_transfer.svg)

![PMOS Transconductance](results/pmos_gm.svg)

## 7. NMOS vs PMOS Results

| Parameter | NMOS | PMOS |
|---|---:|---:|
| Threshold voltage magnitude | 0.7211 V | 0.7157 V |
| Maximum drain current | ≈500 µA | ≈200 µA |
| Maximum transconductance | ≈533 µS | 240.026 µS |

Threshold voltages were extracted using a reference current of 6.6667 µA. Approximate values were obtained from simulation graphs.

## 8. Key Learnings

- MOSFET operating regions
- Threshold voltage extraction
- Transconductance and output resistance
- Intrinsic transistor gain
- Transistor sizing trade-offs
- SPICE netlists and simulation scripting
- NMOS and PMOS performance comparison

## 9. Repository Structure

- `schematics/` — Xschem circuit files
- `scripts/` — Ngspice simulation scripts
- `results/` — SVG simulation graphs

## 10. Future Work

- Channel length characterization
- Current mirror design
- Common-source amplifier
- Differential amplifier
- Dynamic comparator design

## Conclusion

This project provides practical experience in transistor-level simulation and characterization using open-source analog IC design tools. The results establish a foundation for transistor sizing, biasing, gain analysis and comparator design.
