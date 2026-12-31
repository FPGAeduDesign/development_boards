# 09 · Traffic light

[Español](README.es.md) · [← 08](../08_pwm/README.md) · [All examples](../../README.md) · [10 →](../10_uart_tx/README.md)

<img src="docs/portada.png" width="600" alt="Traffic light">

**Level 2** · VHDL · uses the LEDs, the OLED and S1

## What you will see on your board

**Green** 5 s, **yellow** 2 s and **red** 5 s. The board LEDs are red, so tell them apart by position:

| LED | Meaning |
|---|---|
| LD1, LD2, LD3 | red, yellow and green for cars |
| LD7 | pedestrian: wait |
| LD8 | pedestrian: walk |

The **OLED** shows the state and the seconds left (in Spanish). **S1** is the pedestrian button: during green it shortens it to 2 s.

## What you learn

- Designing a state machine.
- Running a countdown in each state.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`control.vhd`](src/control.vhd) · [`divisor.vhd`](src/divisor.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`letras.vhd`](src/letras.vhd) · [`oled.vhd`](src/oled.vhd) · [`placa.vhd`](src/placa.vhd) · [`textos.vhd`](src/textos.vhd) · [`semaforo.vhd`](src/semaforo.vhd).

## State machines

`control.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_control_estado-oscuro.png">
  <img src="docs/fsm_control_estado.png" alt="State machine control.estado">
</picture>

[SVG](docs/fsm_control_estado.svg)

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Change the times in `control.vhd`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `btn` | S1 | 34 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
