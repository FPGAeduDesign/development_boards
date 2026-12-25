# 10 · UART: transmit

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

The board sends `Hola desde la Explorer Edge-9k` to the PC every second, at **115200 baud** (8 data bits, no parity, 1 stop bit). It teaches serial communication: the bits of a byte go out **one after another** on a single wire.

## Blocks

- `transmisor.vhd`: sends one byte.
- `mensaje.vhd`: gives the text character by character.
- `divisor.vhd`: one pulse per second.
- `placa.vhd`: the board clock frequency.
- `uart_tx.vhd`: connects the blocks.

## Pins

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `tx` | UART → PC | 51 |

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).
3. Open a serial monitor at **115200** on the board port (on Linux usually `/dev/ttyUSB1`). A 3.3 V USB-serial module also works: its RXD to **pin 51**, and GND to GND.

On V1.0, LD6 shares a line with this pin: seeing it lit and flickering while sending is expected.

## Try it

Change `TEXTO` in `mensaje.vhd` to your name.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
