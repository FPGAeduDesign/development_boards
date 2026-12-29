# 02 · Logic gates

[Español](README.es.md) · [← 01](../01_interruptores/README.md) · [All examples](../../README.md) · [03 →](../03_binario_display/README.md)

<img src="docs/portada.png" width="600" alt="Logic gates">

**Level 1** · VHDL · uses DIP 1, DIP 2 and LEDs

## What you will see on your board

DIP 1 is `a` and DIP 2 is `b`. Each LED shows one gate.

| a | b | LED4 AND | LED5 OR | LED6 XOR | LED7 NAND |
|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 1 |
| 1 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 1 | 1 | 0 | 0 |

## What you learn

- The basic logic gates.
- That in hardware they all work at once.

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

- [`compuertas.vhd`](src/compuertas.vhd)

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `a` | DIP 1 | 20 |
| `b` | DIP 2 | 19 |
| `led[0]` | LED4 | 24 |
| `led[1]` | LED5 | 23 |
| `led[2]` | LED6 | 22 |
| `led[3]` | LED7 | 21 |

All signals are 3.3 V.

</details>
