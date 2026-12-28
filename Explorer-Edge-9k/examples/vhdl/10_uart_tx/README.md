# 10 · UART: transmit

[Español](README.es.md) · [← 09](../09_semaforo/README.md) · [All examples](../../README.md) · [11 →](../11_uart_rx/README.md)

<img src="docs/portada.png" width="600" alt="UART: transmit">

**Level 3** · VHDL · uses UART

The board sends `Hola desde la Explorer Edge-9k` to the PC every second, at **115200 baud** (8 data bits, no parity, 1 stop bit). It teaches serial communication: the bits of a byte go out **one after another** on a single wire.

## What you learn

- The framing of a serial byte: start, data and stop.
- Generating the 115200 baud rate.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).
3. Open a serial monitor at **115200** on the board port (on Linux usually `/dev/ttyUSB1`). A 3.3 V USB-serial module also works: its RXD to **pin 51**, and GND to GND.

On V1.0, LD6 shares a line with this pin: seeing it lit and flickering while sending is expected.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `transmisor.vhd`: sends one byte.
- `mensaje.vhd`: gives the text character by character.
- `divisor.vhd`: one pulse per second.
- `placa.vhd`: the board clock frequency.
- `uart_tx.vhd`: connects the blocks.

## Try it

Change `TEXTO` in `mensaje.vhd` to your name.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `tx` | UART → PC | 51 |

</details>
