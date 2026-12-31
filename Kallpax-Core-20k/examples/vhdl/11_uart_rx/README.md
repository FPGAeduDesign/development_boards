# 11 · UART: receive

[Español](README.es.md) · [← 10](../10_uart_tx/README.md) · [All examples](../../README.md) · [12 →](../12_oled/README.md)

<img src="docs/portada.png" width="600" alt="UART: receive">

**Level 3** · VHDL · uses the UART of the USB-C port and the LEDs

## What you will see on your board

Type a letter in the terminal: the LEDs show its ASCII code, with **LD1** as bit 0, and the board sends it back (echo).

## What you learn

- Receiving a serial frame by sampling the middle of each bit.
- Replying with the same data.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).
4. The board creates **two serial ports**: the UART is the **second one** (usually `/dev/ttyUSB1` on Linux). Open it at **115200 baud**, 8 bits, no parity.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`uart_rx.vhd`](src/uart_rx.vhd).

## Try it

Send letters back in upper case.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `rx` | UART, from the PC | 3 |
| `tx` | UART, to the PC | 4 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
