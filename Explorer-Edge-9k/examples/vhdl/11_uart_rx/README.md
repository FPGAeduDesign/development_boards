# 11 · UART: receive

[Español](README.es.md) · [← 10](../10_uart_tx/README.md) · [All examples](../../README.md) · [12 →](../12_adc_oled/README.md)

<img src="docs/portada.png" width="600" alt="UART: receive">

**Level 3** · VHDL · uses UART and display

What you type in the serial monitor reaches the board: each **digit** appears on the display and pushes the previous ones (type `2026`). The board echoes every key. It teaches serial **reception**: detect the start bit and sample each bit in the middle.

## What you learn

- Detecting the start bit.
- Sampling each bit in the middle.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).
3. Connect a **3.3 V** USB-serial module to the header: module TXD to **pin 50**, RXD to **pin 51**, and GND to GND.
4. Open a serial monitor at **115200** on the module port (on Linux: `screen /dev/ttyACM0 115200`; exit with Ctrl+A, K, y).
5. Type digits.

V1.0 needs the module: the on-board programmer carries data from the FPGA to the PC, but not from the PC to the FPGA.

On V1.0, LD5 and LD6 share the UART lines: seeing them lit or flickering is expected.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `receptor.vhd`: receives one byte.
- `transmisor.vhd`: echoes the byte to the PC.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`: those of the counter.
- `placa.vhd`: the board clock frequency.
- `uart_rx.vhd`: stores the digits and connects the blocks.

## Try it

Make the `c` key clear the display.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rx` | PC → UART | 50 | 3.3 V |
| `tx` | UART → PC | 51 | 3.3 V |
| `seg[0]` | A | 84 | 1.8 V |
| `seg[1]` | B | 82 | 1.8 V |
| `seg[2]` | C | 80 | 1.8 V |
| `seg[3]` | D | 77 | 3.3 V |
| `seg[4]` | E | 76 | 3.3 V |
| `seg[5]` | F | 83 | 1.8 V |
| `seg[6]` | G | 81 | 1.8 V |
| `seg[7]` | dot | 79 | 1.8 V |
| `dig[0]` | DIG1 | 85 | 1.8 V |
| `dig[1]` | DIG2 | 86 | 1.8 V |
| `dig[2]` | DIG3 | 3 | 1.8 V |
| `dig[3]` | DIG4 | 4 | 1.8 V |

</details>
