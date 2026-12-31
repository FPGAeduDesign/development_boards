# 02 · Logic gates

[Español](README.es.md) · [← 01](../01_interruptores/README.md) · [All examples](../../README.md) · [03 →](../03_binario_oled/README.md)

<img src="docs/portada.png" width="600" alt="Logic gates">

**Level 1** · VHDL · uses SW1, SW2 and the 8 LEDs

## What you will see on your board

Move **SW1** (A) and **SW2** (B). Each LED is a different gate:

| LD1 | LD2 | LD3 | LD4 | LD5 | LD6 | LD7 | LD8 |
|---|---|---|---|---|---|---|---|
| AND | OR | XOR | NAND | NOR | XNOR | NOT A | NOT B |

With both switches down five LEDs are on, LD4 to LD8: that is correct.

## What you learn

- Writing logic equations.
- Checking a truth table.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`placa.vhd`](src/placa.vhd) · [`compuertas.vhd`](src/compuertas.vhd).

## Try it

Make LD1 the majority of three switches.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `sw[0..1]` | SW1 to SW2 | 7 10 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
