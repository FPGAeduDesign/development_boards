# 08 · RGB LED with PWM

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

The RGB LED fades from off to full brightness in red, then green, then blue, one second each. It teaches **PWM**: brightness depends on how long the output is on in each period.

## Blocks

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `rampa.vhd`: chooses the brightness level and the color.
- `pwm.vhd`: turns the level into pulses.
- `rgb_pwm.vhd`: connects both blocks.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rst` | SW1 | 49 | 3.3 V |
| `rgb[0]` | Red | 16 | 1.8 V |
| `rgb[1]` | Green | 18 | 3.3 V |
| `rgb[2]` | Blue | 17 | 3.3 V |

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).
3. Press SW1 to start again in red.

On V1.0, SW1 shares a line with LD3: LD3 lighting up when you press it is expected.

## Try it

Turn on two colors at once to get yellow, cyan or magenta.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
