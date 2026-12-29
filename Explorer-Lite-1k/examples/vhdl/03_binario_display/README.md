# 03 · Binary to display

[Español](README.es.md) · [← 02](../02_compuertas/README.md) · [All examples](../../README.md) · [04 →](../04_parpadeo/README.md)

<img src="docs/portada.png" width="600" alt="Binary to display">

**Level 1** · VHDL · uses DIP switches and the display

## What you will see on your board

The four switches form a number and the rightmost digit shows it in hexadecimal, 0 to F. **DIP 1 is the most significant bit.**

## What you learn

- Writing a 7-segment decoder.
- Using one block inside another.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 or later.
2. Connect the USB-C marked **JTAG**.
3. Press **Build and Program** (loads SRAM).

> [!NOTE]
> The LEDs share lines with the display digit selects: seeing them light up is expected.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- [`binario_display.vhd`](src/binario_display.vhd)
- [`deco7seg.vhd`](src/deco7seg.vhd)

## Try it

Change `dig` to show the number on another digit.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `sw[0]` | DIP 1 | 20 |
| `sw[1]` | DIP 2 | 19 |
| `sw[2]` | DIP 3 | 18 |
| `sw[3]` | DIP 4 | 17 |
| `seg[0]` | A | 34 |
| `seg[1]` | B | 32 |
| `seg[2]` | C | 30 |
| `seg[3]` | D | 29 |
| `seg[4]` | E | 28 |
| `seg[5]` | F | 33 |
| `seg[6]` | G | 31 |
| `seg[7]` | dot | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |

All signals are 3.3 V.

</details>
