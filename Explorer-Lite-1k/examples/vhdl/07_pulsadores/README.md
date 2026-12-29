# 07 · Manual counter

[Español](README.es.md) · [← 06](../06_contador/README.md) · [All examples](../../README.md) · [08 →](../08_rgb_pwm/README.md)

<img src="docs/portada.png" width="600" alt="Manual counter">

**Level 2** · VHDL · uses SW1, SW2 and the display

## What you will see on your board

**SW1** adds 1, **SW2** subtracts 1 and both at once go back to **0000**.

## What you learn

- **Debouncing:** a button changes many times when pressed.
- Counting in BCD.
- Multiplexing the display.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 or later.
2. Connect the USB-C marked **JTAG**.
3. Press **Build and Program** (loads SRAM).

> [!NOTE]
> The LEDs share lines with the display digit selects: seeing them light up is expected.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- [`antirrebote.vhd`](src/antirrebote.vhd)
- [`bcd.vhd`](src/bcd.vhd)
- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`display.vhd`](src/display.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`pulsadores.vhd`](src/pulsadores.vhd)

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
| `inc` | SW1 | 13 |
| `dec` | SW2 | 44 |

All signals are 3.3 V.

</details>
