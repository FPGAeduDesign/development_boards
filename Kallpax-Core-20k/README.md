# Kallpax Core-20k

[Español](README.es.md) · [All boards](../README.en.md)

A board with a **Gowin GW2AR-18** FPGA for video, audio, networking and full-system projects.

<img src="docs/img/placa.png" width="640" alt="Kallpax Core-20k">

## What is on board

| Block | Detail |
|---|---|
| Video | HDMI output |
| Camera | 24-pin DVP connector |
| Audio | I2S output (MAX98357A) and stereo input (PCM1808) |
| Network | Ethernet 10/100 (LAN8742A) |
| Storage | microSD and 64 Mbit SPI flash |
| Analog | 8-channel 12-bit ADC (MCP3208) |
| Controls | I2C OLED, 8 LEDs, 8 switches and buttons |
| Expansion | 32 GPIO on a 2×20 header |

## Specifications

| Resource | Value |
|---|---|
| Logic | 20 736 LUT4 · 15 552 FF |
| Block RAM | 828 Kbit |
| SDRAM | 8 MB in the same package |
| 18×18 multipliers | 48 |
| PLL | 4 |
| Clock | 100 MHz |
| Programmer | On-board CH32V203: JTAG and UART over USB-C |

Device: `GW2AR-LV18EQ144C8/I7`.

## User manual

<a href="docs/Manual_Kallpax_Core-20k_v1.2_es.pdf"><img src="docs/img/manual.png" alt="Manual pages"></a>

**[Open the manual (PDF, v1.2, in Spanish)](docs/Manual_Kallpax_Core-20k_v1.2_es.pdf)**: schematics and pin assignment of each peripheral.

## Examples

Examples for this board are in development. Meanwhile, use the [base constraints file](hardware/kallpax_core_20k.cst).
