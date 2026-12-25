# 04 · Blinking an LED

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

LD1 is on for half a second and off for half a second. It is the first design with a **clock**: the FPGA counts 27 million cycles per second, so to see a change you have to **count cycles**.

## Blocks

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `divisor.vhd`: gives one pulse every given number of cycles.
- `parpadeo.vhd`: toggles the LED on each pulse.

## Pins

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `led` | LD1 | 47 |

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).

## Try it

Change `CLK_HZ / 2` to `CLK_HZ / 10`. How many times does it blink per second?

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
