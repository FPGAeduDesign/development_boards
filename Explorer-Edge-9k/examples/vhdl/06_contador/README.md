# 06 · Counter on the display

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

The display counts from 0000 to 9999, 33 numbers per second. With DIP 4 ON it counts down and SW1 clears it. It teaches chained **BCD counters** and **multiplexing**: only one digit is on at a time, but they switch so fast that all four are seen.

## Blocks

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `display.vhd`: shows four digits in turns.
- `divisor.vhd`: paces counting and refresh.
- `bcd.vhd`: one decimal digit; used four times.
- `deco7seg.vhd`: number to segments.
- `contador.vhd`: connects the blocks.

## Pins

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

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).

On V1.0, SW1 shares a line with LD3: LD3 lighting up when you press it is expected.

## Why not use `/ 10` and `mod 10`?

Dividing in hardware takes thousands of LUTs and the design does not fit in this FPGA. Counting in decimal directly takes very few.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
