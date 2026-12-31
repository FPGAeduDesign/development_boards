# 07 · Manual counter

[Español](README.es.md) · [← 06](../06_contador/README.md) · [All examples](../../README.md) · [08 →](../08_pwm/README.md)

<img src="docs/portada.png" width="600" alt="Manual counter">

**Level 2** · VHDL · uses buttons S1 to S3 and the LEDs

## What you will see on your board

**S1** adds 1 and **S2** subtracts 1. **S3** returns to zero. The 8 LEDs show the count in binary, with **LD1** as bit 0. Each press counts only once.

## What you learn

- Debouncing a button.
- Turning a press into a one-cycle pulse.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

> [!WARNING]
> **S3** shares its pin with the microSD. Remove the card before using it.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`antirrebote.vhd`](src/antirrebote.vhd) · [`placa.vhd`](src/placa.vhd) · [`pulsadores.vhd`](src/pulsadores.vhd).

## Try it

Make S1 keep adding while held down.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `inc` | S1 | 34 |
| `dec` | S2 | 35 |
| `rst` | S3 | 38 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
