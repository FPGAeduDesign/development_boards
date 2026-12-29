# 05 · LED sweep

[Español](README.es.md) · [← 04](../04_parpadeo/README.md) · [All examples](../../README.md) · [06 →](../06_contador/README.md)

<img src="docs/portada.png" width="600" alt="LED sweep">

**Level 2** · VHDL · uses the 4 LEDs

## What you will see on your board

The LEDs fill from LED4 to LED7, turn off and fill from LED7 to LED4.

## What you learn

- Shift registers.
- Using a divider as the pace without creating another clock.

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

- [`barrido.vhd`](src/barrido.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`llenado.vhd`](src/llenado.vhd)
- [`placa.vhd`](src/placa.vhd)

## Try it

Change `CICLOS_PASO` to go faster or slower.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `led[0]` | LED4 | 24 |
| `led[1]` | LED5 | 23 |
| `led[2]` | LED6 | 22 |
| `led[3]` | LED7 | 21 |

All signals are 3.3 V.

</details>
