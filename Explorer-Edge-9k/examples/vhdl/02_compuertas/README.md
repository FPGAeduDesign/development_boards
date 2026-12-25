# 02 · Logic gates

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

With two switches you see eight gates at once: each LED shows the result of one.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `a` | DIP 1 | 11 | 1.8 V |
| `b` | DIP 2 | 13 | 1.8 V |
| `led[0]` | LD1 (AND) | 47 | 3.3 V |
| `led[1]` | LD2 (OR) | 53 | 3.3 V |
| `led[2]` | LD3 (XOR) | 49 | 3.3 V |
| `led[3]` | LD4 (NAND) | 48 | 3.3 V |
| `led[4]` | LD5 (NOR) | 50 | 3.3 V |
| `led[5]` | LD6 (XNOR) | 51 | 3.3 V |
| `led[6]` | LD7 (NOT a) | 54 | 3.3 V |
| `led[7]` | LD8 (NOT b) | 55 | 3.3 V |

## Truth table (LD1 to LD8)

| a | b | AND | OR | XOR | NAND | NOR | XNOR | NOT a | NOT b |
|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 |

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).
3. Try the four combinations of DIP 1 and DIP 2 and compare with the table.

**Important (V1.0):** do not press SW1 or SW2 with this design; they share lines with LD3 and LD4.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
