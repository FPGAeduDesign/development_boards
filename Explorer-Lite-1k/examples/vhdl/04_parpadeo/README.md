# 04 · Blinking an LED

[Español](README.es.md) · [← 03](../03_binario_display/README.md) · [All examples](../../README.md) · [05 →](../05_barrido/README.md)

<img src="docs/portada.png" width="600" alt="Blinking an LED">

**Level 1** · VHDL · uses LED4 and the clock

## What you will see on your board

LED4 is on for half a second and off for half a second. The FPGA counts 27 million cycles per second: to see a change you have to **count cycles**.

## What you learn

- Dividing the clock by counting cycles.
- Deriving times from the frequency.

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

- [`divisor.vhd`](src/divisor.vhd)
- [`parpadeo.vhd`](src/parpadeo.vhd)
- [`placa.vhd`](src/placa.vhd)

## Try it

Change `CLK_HZ / 2` to `CLK_HZ / 10`. How many times per second does it blink?

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `led` | LED4 | 24 |

All signals are 3.3 V.

</details>
