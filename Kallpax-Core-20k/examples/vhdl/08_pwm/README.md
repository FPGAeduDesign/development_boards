# 08 · Brightness wave with PWM

[Español](README.es.md) · [← 07](../07_pulsadores/README.md) · [All examples](../../README.md) · [09 →](../09_semaforo/README.md)

<img src="docs/portada.png" width="600" alt="Brightness wave with PWM">

**Level 2** · VHDL · uses the 8 LEDs

## What you will see on your board

A wave of brightness runs along the 8 LEDs, once per second. Each LED fades in and out, slightly after the previous one.

## What you learn

- Controlling brightness with PWM.
- Correcting brightness so the eye sees it as even.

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

Files: [`ola.vhd`](src/ola.vhd) · [`placa.vhd`](src/placa.vhd) · [`pwm.vhd`](src/pwm.vhd).

## Try it

Remove the square (`t * t`) and compare how it looks.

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
