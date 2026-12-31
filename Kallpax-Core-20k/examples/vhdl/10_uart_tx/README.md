# 10 · UART: transmit

[Español](README.es.md) · [← 09](../09_semaforo/README.md) · [All examples](../../README.md) · [11 →](../11_uart_rx/README.md)

<img src="docs/portada.png" width="600" alt="UART: transmit">

**Level 3** · VHDL · uses the UART of the USB-C port

## What you will see on your board

The board sends `Hola desde la Kallpax Core-20k` (“Hello from the Kallpax Core-20k”) every second.

## What you learn

- Building a serial frame: start, 8 data bits and stop.
- Sending a text one letter at a time.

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

Files: [`divisor.vhd`](src/divisor.vhd) · [`mensaje.vhd`](src/mensaje.vhd) · [`placa.vhd`](src/placa.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`uart_tx.vhd`](src/uart_tx.vhd).

## Try it

Write your name in `mensaje.vhd`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `tx` | UART, to the PC | 4 |

All signals are 3.3 V.

</details>
