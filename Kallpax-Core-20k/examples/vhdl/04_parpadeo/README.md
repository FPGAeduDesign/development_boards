# 04 · Blinking an LED

[Español](README.es.md) · [← 03](../03_binario_oled/README.md) · [All examples](../../README.md) · [05 →](../05_barrido/README.md)

<img src="docs/portada.png" width="600" alt="Blinking an LED">

**Level 1** · VHDL · uses the 100 MHz clock and LD1

## What you will see on your board

**LD1** toggles every half second: 0.5 s on and 0.5 s off.

## What you learn

- Counting cycles of a 100 MHz clock.
- Using an enable pulse instead of a second clock.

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

Files: [`divisor.vhd`](src/divisor.vhd) · [`placa.vhd`](src/placa.vhd) · [`parpadeo.vhd`](src/parpadeo.vhd).

## Try it

Make it blink five times per second.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `led` | LD1 | 9 |

All signals are 3.3 V.

</details>
