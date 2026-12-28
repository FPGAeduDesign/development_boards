# 08 · RGB LED with PWM

[Español](README.es.md) · [← 07](../07_pulsadores/README.md) · [All examples](../../README.md) · [09 →](../09_semaforo/README.md)

<img src="docs/portada.png" width="600" alt="RGB LED with PWM">

**Level 2** · VHDL · uses the RGB LED and SW1

The RGB LED fades from off to full brightness in red, then green, then blue, one second each. It teaches **PWM**: brightness depends on how long the output is on in each period.

## What you learn

- Controlling brightness with PWM.
- Separating the block that picks the level from the one that makes the pulses.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).
3. Press SW1 to start again in red.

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
- `rampa.vhd`: chooses the brightness level and the color.
- `pwm.vhd`: turns the level into pulses.
- `rgb_pwm.vhd`: connects both blocks.

## Try it

Turn on two colors at once to get yellow, cyan or magenta.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rst` | SW1 | 49 | 3.3 V |
| `rgb[0]` | Red | 16 | 1.8 V |
| `rgb[1]` | Green | 18 | 3.3 V |
| `rgb[2]` | Blue | 17 | 3.3 V |

</details>
