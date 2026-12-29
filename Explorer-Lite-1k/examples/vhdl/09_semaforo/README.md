# 09 · Traffic light

[Español](README.es.md) · [← 08](../08_rgb_pwm/README.md) · [All examples](../../README.md) · [10 →](../10_uart_tx/README.md)

<img src="docs/portada.png" width="600" alt="Traffic light">

**Level 2** · VHDL · uses the RGB LED, the display and SW1

## What you will see on your board

**Green** 5 s, **yellow** 2 s and **red** 5 s. The rightmost digit shows the seconds left. **SW1** is the pedestrian button: during green it shortens it to 2 s. Yellow looks somewhat orange.

## What you learn

- Designing a state machine.
- Running a countdown in each state.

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

- [`control.vhd`](src/control.vhd)
- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`semaforo.vhd`](src/semaforo.vhd)

## State machines

`control.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_control_estado-oscuro.png">
  <img src="docs/fsm_control_estado.png" alt="control.estado">
</picture>

[SVG](docs/fsm_control_estado.svg)

## Try it

Change the times in `control.vhd`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `seg[0]` | A | 34 |
| `seg[1]` | B | 32 |
| `seg[2]` | C | 30 |
| `seg[3]` | D | 29 |
| `seg[4]` | E | 28 |
| `seg[5]` | F | 33 |
| `seg[6]` | G | 31 |
| `seg[7]` | dot | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |
| `peaton` | SW1 | 13 |
| `rgb[0]` | RGB red | 9 |
| `rgb[1]` | RGB green | 11 |
| `rgb[2]` | RGB blue | 10 |

All signals are 3.3 V.

</details>
