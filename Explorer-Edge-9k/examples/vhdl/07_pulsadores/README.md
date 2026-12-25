# 07 · Manual counter

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

SW1 adds 1, SW2 subtracts 1 and both at once clear the counter to 0000. It teaches **debouncing**: a mechanical button changes many times when pressed, and without a filter it would count several.

## Blocks

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `display.vhd`: shows four digits in turns.
- `antirrebote.vhd`: filters a button and gives one pulse per press.
- `bcd.vhd` and `deco7seg.vhd`: the same as in the previous counter.
- `pulsadores.vhd`: connects the blocks.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `inc` | SW1 | 49 | 3.3 V |
| `dec` | SW2 | 48 | 3.3 V |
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

On V1.0, SW1 and SW2 share lines with LD3 and LD4: seeing them light up is expected.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
