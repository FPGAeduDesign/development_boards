# 06 · Counter on the display

[Español](README.es.md) · [← 05](../05_barrido/README.md) · [All examples](../../README.md) · [07 →](../07_pulsadores/README.md)

<img src="docs/portada.png" width="600" alt="Counter on the display">

**Level 2** · VHDL · uses the display, SW1 and DIP 4

The display counts from 0000 to 9999, 33 numbers per second. With DIP 4 ON it counts down and SW1 clears it. It teaches chained **BCD counters** and **multiplexing**: only one digit is on at a time, but they switch so fast that all four are seen.

## What you learn

- Chaining BCD counters.
- Multiplexing four digits.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).

On V1.0, SW1 shares a line with LD3: LD3 lighting up when you press it is expected.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `display.vhd`: shows four digits in turns.
- `divisor.vhd`: paces counting and refresh.
- `bcd.vhd`: one decimal digit; used four times.
- `deco7seg.vhd`: number to segments.
- `contador.vhd`: connects the blocks.

## Why not use `/ 10` and `mod 10`?

Dividing in hardware takes thousands of LUTs and the design does not fit in this FPGA. Counting in decimal directly takes very few.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rst` | SW1 | 49 | 3.3 V |
| `dir` | DIP 4 | 15 | 1.8 V |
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
