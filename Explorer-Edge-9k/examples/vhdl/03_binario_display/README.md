# 03 · Binary to display

[Español](README.es.md) · [← 02](../02_compuertas/README.md) · [All examples](../../README.md) · [04 →](../04_parpadeo/README.md)

<img src="docs/portada.png" width="600" alt="Binary to display">

**Level 1** · VHDL · uses DIP switches and display

The four switches form a binary number and the display shows it in hexadecimal, from 0 to F. **DIP 1 is the most significant bit**: ON, OFF, ON, OFF is `1010`, shown as **A**. It teaches a **decoder** and using one block inside another.

## What you learn

- Writing a 7-segment decoder.
- Using one block inside another.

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

- `deco7seg.vhd`: 4-bit number to segments.
- `binario_display.vhd`: connects switches, decoder and display.

## Try it

Change `dig` to show the number on another digit, or on all four.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `sw[0]` | DIP 1 | 11 | 1.8 V |
| `sw[1]` | DIP 2 | 13 | 1.8 V |
| `sw[2]` | DIP 3 | 14 | 1.8 V |
| `sw[3]` | DIP 4 | 15 | 1.8 V |
| `seg[0]` | A | 84 | 1.8 V |
| `seg[1]` | B | 82 | 1.8 V |
| `seg[2]` | C | 80 | 1.8 V |
| `seg[3]` | D | 77 | 3.3 V |
| `seg[4]` | E | 76 | 3.3 V |
| `seg[5]` | F | 83 | 1.8 V |
| `seg[6]` | G | 81 | 1.8 V |
| `seg[7]` | dot | 79 | 1.8 V |
| `dig[0]` | DIG1 | 85 | 1.8 V |
| `dig[1]` | DIG2 | 86 | 1.8 V |
| `dig[2]` | DIG3 | 3 | 1.8 V |
| `dig[3]` | DIG4 | 4 | 1.8 V |

</details>
