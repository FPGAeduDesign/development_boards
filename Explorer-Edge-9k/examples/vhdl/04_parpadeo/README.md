# 04 · Blinking an LED

[Español](README.es.md) · [← 03](../03_binario_display/README.md) · [All examples](../../README.md) · [05 →](../05_barrido/README.md)

<img src="docs/portada.png" width="600" alt="Blinking an LED">

**Level 1** · VHDL · uses LD1 and the clock

LD1 is on for half a second and off for half a second. It is the first design with a **clock**: the FPGA counts 27 million cycles per second, so to see a change you have to **count cycles**.

## What you learn

- Dividing the clock by counting cycles.
- Deriving times from the frequency.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `divisor.vhd`: gives one pulse every given number of cycles.
- `parpadeo.vhd`: toggles the LED on each pulse.

## Try it

Change `CLK_HZ / 2` to `CLK_HZ / 10`. How many times does it blink per second?

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `led` | LD1 | 47 |

</details>
