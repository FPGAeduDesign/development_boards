# 05 · 8-LED sweep

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

The LEDs fill from LD1 to LD8, clear, and fill from LD8 to LD1. It teaches structural design: a **divider** sets the pace and a **shift register** moves the light, both on the same 27 MHz clock.

## Blocks

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `divisor.vhd`: one pulse every 90 ms.
- `llenado.vhd`: 8-bit shift register.
- `barrido.vhd`: connects both blocks.

## Pins

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `led[0]` | LD1 | 47 |
| `led[1]` | LD2 | 53 |
| `led[2]` | LD3 | 49 |
| `led[3]` | LD4 | 48 |
| `led[4]` | LD5 | 50 |
| `led[5]` | LD6 | 51 |
| `led[6]` | LD7 | 54 |
| `led[7]` | LD8 | 55 |

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).

**Important (V1.0):** do not press SW1 or SW2 while this design runs; they share a line with LD3 and LD4.

## Try it

Change `CICLOS_PASO` to make it faster or slower.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
