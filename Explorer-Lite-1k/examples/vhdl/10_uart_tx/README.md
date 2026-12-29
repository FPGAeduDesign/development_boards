# 10 · UART: transmit

[Español](README.es.md) · [← 09](../09_semaforo/README.md) · [All examples](../../README.md) · [11 →](../11_uart_rx/README.md)

<img src="docs/portada.png" width="600" alt="UART: transmit">

**Level 3** · VHDL · uses the UART

## What you will see on your board

The board sends `Hola desde la Explorer Lite-1k` every second at **115200 baud** through the USB-C marked **UART** (CH340). For example on Linux: `screen /dev/ttyUSB0 115200` (the number may differ; quit with Ctrl+A, K, y).

The blue RGB channel shares this pin: seeing it flicker is expected.

## What you learn

- The serial byte format: start, data and stop.
- Generating 115200 baud.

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

- [`divisor.vhd`](src/divisor.vhd)
- [`mensaje.vhd`](src/mensaje.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)
- [`uart_tx.vhd`](src/uart_tx.vhd)

## Try it

Change `TEXTO` in `mensaje.vhd` to your name.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `tx` | UART TX (CH340) | 10 |

All signals are 3.3 V.

</details>
