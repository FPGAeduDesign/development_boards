# 01 · Switches → LEDs

[Español](README.es.md) · [All examples](../../README.md) · [02 →](../02_compuertas/README.md)

<img src="docs/portada.png" width="600" alt="Switches → LEDs">

**Level 1** · VHDL · uses the 8 switches and the 8 LEDs

## What you will see on your board

Each switch lights its LED: **SW1** lights **LD1**, up to **SW8** and **LD8**. It is the first project: it checks that the board, the tools and programming work.

## What you learn

- Connecting inputs to outputs in VHDL.
- Running the whole flow: build and load the board.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`interruptores.vhd`](src/interruptores.vhd).

## Try it

Invert the LEDs with `led <= not sw;`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `sw[0..7]` | SW1 to SW8 | 7 10 12 23 25 27 29 32 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
