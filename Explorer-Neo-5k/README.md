# Explorer Neo-5k

[Español](README.es.md) · [All boards](../README.en.md)

A **Gowin GW1N-4** FPGA with DSP multipliers, for control and signal-processing projects.

<img src="docs/img/placa.png" width="640" alt="Explorer Neo-5k">

## What is on board

| Block | Detail |
|---|---|
| Displays | Connector for a 16×2 LCD and for an I2C OLED |
| Display | 7-segment, 4 digits |
| Controls | 4 LEDs, 1 RGB LED, 4 switches and 2 buttons |
| Communication | UART (CH340) and I2C |
| Expansion | 29 GPIO pins |
| Optional memory | 🟠 8 MB SPI PSRAM (optional) |

## Specifications

| Resource | Value |
|---|---|
| Logic | 4 608 LUT4 · 3 456 FF |
| Block RAM | 180 Kbit |
| User flash | 256 Kbit |
| 18×18 multipliers | 16 |
| PLL | 2 |
| Clock | 27 MHz |
| Programmer | On-board BL702, over USB-C |

Device: `GW1N-LV4`.

## User manual

<a href="docs/UserManual_ExplorerNeo5K_es.pdf"><img src="docs/img/manual.png" alt="Manual pages"></a>

**[Open the manual (PDF, v1.1, in Spanish)](docs/UserManual_ExplorerNeo5K_es.pdf)**: schematics, location of each peripheral and pin assignment.

## Examples

Examples for this board are in development.
