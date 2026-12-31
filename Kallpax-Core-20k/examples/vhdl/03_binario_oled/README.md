# 03 · Binary on the OLED

[Español](README.es.md) · [← 02](../02_compuertas/README.md) · [All examples](../../README.md) · [04 →](../04_parpadeo/README.md)

<img src="docs/portada.png" width="600" alt="Binary on the OLED">

**Level 1** · VHDL · uses the 8 switches, the OLED and the LEDs

## What you will see on your board

The 8 switches form a number. The **OLED** shows it in binary, hexadecimal and decimal (0 to 255). **SW8** is the most significant bit. The LEDs copy the switches.

## What you learn

- Showing a number in three bases.
- Converting binary to decimal by adding 3 and shifting.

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

Files: [`bin_bcd.vhd`](src/bin_bcd.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`letras.vhd`](src/letras.vhd) · [`oled.vhd`](src/oled.vhd) · [`placa.vhd`](src/placa.vhd) · [`textos.vhd`](src/textos.vhd) · [`binario_oled.vhd`](src/binario_oled.vhd).

## State machines

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Show the number as signed (two's complement).

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `sw[0..7]` | SW1 to SW8 | 7 10 12 23 25 27 29 32 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
