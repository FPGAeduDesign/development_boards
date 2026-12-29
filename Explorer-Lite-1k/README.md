# Explorer Lite-1k

[Español](README.es.md) · [All boards](../README.en.md)

The entry board of the Explorer series, with a **Gowin GW1NZ-1** FPGA, for your first steps in digital design.

<img src="docs/img/placa.png" width="640" alt="Explorer Lite-1k">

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
| Logic | 1 152 LUT4 · 864 FF |
| Block RAM | 72 Kbit |
| User flash | 64 Kbit |
| PLL | 1 |
| Clock | 27 MHz |
| Programmer | On-board BL702, over USB-C |

Device: `GW1NZ-LV1`.

## User manual

<a href="docs/UserManualExplorerLite1k.pdf"><img src="docs/img/manual.png" alt="Manual pages"></a>

**[Open the manual (PDF, v1.4, in Spanish)](docs/UserManualExplorerLite1k.pdf)**: schematics, location of each peripheral and pin assignment.

## Examples

[14 VHDL examples](examples/README.md), tested on the board: LEDs, display, RGB, UART, I2C, OLED and LCD.
