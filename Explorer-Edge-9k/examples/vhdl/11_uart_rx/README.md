# 11 · UART: receive

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

What you type in the serial monitor reaches the board: each **digit** appears on the display and pushes the previous ones (type `2026`). The board echoes every key. It teaches serial **reception**: detect the start bit and sample each bit in the middle.

## Blocks

- `receptor.vhd`: receives one byte.
- `transmisor.vhd`: echoes the byte to the PC.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`: those of the counter.
- `placa.vhd`: the board clock frequency.
- `uart_rx.vhd`: stores the digits and connects the blocks.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rx` | PC → UART | 50 | 3.3 V |
| `tx` | UART → PC | 51 | 3.3 V |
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
3. Connect a **3.3 V** USB-serial module to the header: module TXD to **pin 50**, RXD to **pin 51**, and GND to GND.
4. Open a serial monitor at **115200** on the module port (on Linux: `screen /dev/ttyACM0 115200`; exit with Ctrl+A, K, y).
5. Type digits.

V1.0 needs the module: the on-board programmer carries data from the FPGA to the PC, but not from the PC to the FPGA.

On V1.0, LD5 and LD6 share the UART lines: seeing them lit or flickering is expected.

## Try it

Make the `c` key clear the display.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
