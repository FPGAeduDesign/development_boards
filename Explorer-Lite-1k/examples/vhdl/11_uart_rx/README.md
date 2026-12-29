# 11 · UART: receive

[Español](README.es.md) · [← 10](../10_uart_tx/README.md) · [All examples](../../README.md) · [12 →](../12_escaner_i2c/README.md)

<img src="docs/portada.png" width="600" alt="UART: receive">

**Level 3** · VHDL · uses the UART and the display

## What you will see on your board

What you type in the serial monitor (115200, the **UART** USB-C port) reaches the board: each **digit** appears on the display and pushes the previous ones. The board echoes every key.

## What you learn

- Detecting the start bit.
- Sampling each bit in the middle.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 or later.
2. Connect the USB-C marked **JTAG**.
3. Press **Build and Program** (loads SRAM).

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`display.vhd`](src/display.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`receptor.vhd`](src/receptor.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)
- [`uart_rx.vhd`](src/uart_rx.vhd)

## Try it

Make the `c` key clear the display.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `seg[0]` | A | 34 |
| `seg[1]` | B | 32 |
| `seg[2]` | C | 30 |
| `seg[3]` | D | 29 |
| `seg[4]` | E | 28 |
| `seg[5]` | F | 33 |
| `seg[6]` | G | 31 |
| `seg[7]` | dot | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |
| `rx` | UART RX (CH340) | 11 |
| `tx` | UART TX (CH340) | 10 |

All signals are 3.3 V.

</details>
