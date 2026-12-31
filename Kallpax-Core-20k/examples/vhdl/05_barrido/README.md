# 05 · 8-LED sweep

[Español](README.es.md) · [← 04](../04_parpadeo/README.md) · [All examples](../../README.md) · [06 →](../06_contador/README.md)

<img src="docs/portada.png" width="600" alt="8-LED sweep">

**Level 2** · VHDL · uses the 8 LEDs

## What you will see on your board

The LEDs turn on one by one until the row is full, turn off, and fill from the other side. Each step lasts 90 ms.

## What you learn

- Shifting the bits of a register.
- Reversing direction at the end.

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

Files: [`divisor.vhd`](src/divisor.vhd) · [`llenado.vhd`](src/llenado.vhd) · [`placa.vhd`](src/placa.vhd) · [`barrido.vhd`](src/barrido.vhd).

## Try it

Change `CICLOS_PASO` to double the speed.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
