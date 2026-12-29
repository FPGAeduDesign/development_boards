# 01 · Switches → LEDs

[Español](README.es.md) · [All examples](../../README.md) · [02 →](../02_compuertas/README.md)

<img src="docs/portada.png" width="600" alt="Switches → LEDs">

**Level 1** · VHDL · uses DIP switches and LEDs

## What you will see on your board

Each DIP switch lights its LED: DIP 1 to 4 drive LED4 to LED7. It checks that the board, the tools and programming work.

## What you learn

- Connecting inputs to outputs in VHDL.
- Running the whole flow: build and program.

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

- [`interruptores.vhd`](src/interruptores.vhd)

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `sw[0]` | DIP 1 | 20 |
| `sw[1]` | DIP 2 | 19 |
| `sw[2]` | DIP 3 | 18 |
| `sw[3]` | DIP 4 | 17 |
| `led[0]` | LED4 | 24 |
| `led[1]` | LED5 | 23 |
| `led[2]` | LED6 | 22 |
| `led[3]` | LED7 | 21 |

All signals are 3.3 V.

</details>
