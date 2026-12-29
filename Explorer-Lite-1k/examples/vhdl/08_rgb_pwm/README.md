# 08 · RGB LED with PWM

[Español](README.es.md) · [← 07](../07_pulsadores/README.md) · [All examples](../../README.md) · [09 →](../09_semaforo/README.md)

<img src="docs/portada.png" width="600" alt="RGB LED with PWM">

**Level 2** · VHDL · uses the RGB LED and SW1

## What you will see on your board

The RGB LED fades from off to full brightness in red, then green, then blue, one second each. **SW1** restarts at red.

## What you learn

- Controlling brightness with PWM.
- Separating who decides the level from who makes the pulses.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 or later.
2. Connect the USB-C marked **JTAG**.
3. Press **Build and Program** (loads SRAM).

> [!WARNING]
> The green RGB channel shares pin 11 with the CH340 output. **Unplug the USB-C cable marked UART** before loading this example and use only the JTAG one.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- [`placa.vhd`](src/placa.vhd)
- [`pwm.vhd`](src/pwm.vhd)
- [`rampa.vhd`](src/rampa.vhd)
- [`rgb_pwm.vhd`](src/rgb_pwm.vhd)

## Try it

Light two colors at once to get yellow, cyan or magenta.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `rst` | SW1 | 13 |
| `rgb[0]` | RGB red | 9 |
| `rgb[1]` | RGB green | 11 |
| `rgb[2]` | RGB blue | 10 |

All signals are 3.3 V.

</details>
