# 07 · Manual counter

[Español](README.es.md) · [← 06](../06_contador/README.md) · [All examples](../../README.md) · [08 →](../08_rgb_pwm/README.md)

<img src="docs/portada.png" width="600" alt="Manual counter">

**Level 2** · VHDL · uses SW1, SW2 and the display

## What you will see on your board

**SW1** adds 1, **SW2** subtracts 1 and both at once go back to **0000**.

## What you learn

- **Debouncing:** a button changes many times when pressed; without a filter it would count several.
- Counting in **BCD**, one decimal digit in each group of 4 bits.
- Showing four digits in turns (multiplexing).

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode).
2. Connect the board over USB.
3. Press **Build and Program** (loads SRAM).

> [!NOTE]
> On V1.0, SW1 and SW2 share lines with LD3 and LD4: seeing them light up is expected.

## In the simulation

Each press bounces several times before settling: the filter counts only one.

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

| File | What it does |
|---|---|
| `pulsadores.vhd` | Connects the blocks |
| `antirrebote.vhd` | One pulse per press |
| `bcd.vhd` · `deco7seg.vhd` | Counts and converts to segments |
| `display.vhd` | Shows the four digits in turns |
| `placa.vhd` | Board clock frequency |

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `inc` | SW1 | 49 | 3.3 V |
| `dec` | SW2 | 48 | 3.3 V |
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

</details>
