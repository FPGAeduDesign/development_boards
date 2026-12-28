# 05 · 8-LED sweep

[Español](README.es.md) · [← 04](../04_parpadeo/README.md) · [All examples](../../README.md) · [06 →](../06_contador/README.md)

<img src="docs/portada.png" width="600" alt="8-LED sweep">

**Level 2** · VHDL · uses the 8 LEDs

The LEDs fill from LD1 to LD8, clear, and fill from LD8 to LD1. It teaches structural design: a **divider** sets the pace and a **shift register** moves the light, both on the same 27 MHz clock.

## What you learn

- Shift registers.
- Pacing logic with a divider without creating another clock.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).

> [!WARNING]
> **V1.0:** do not press SW1 or SW2 while this design runs; they share a line with LD3 and LD4.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `placa.vhd`: the board clock frequency; all timings are computed from it.
- `divisor.vhd`: one pulse every 90 ms.
- `llenado.vhd`: 8-bit shift register.
- `barrido.vhd`: connects both blocks.

## Try it

Change `CICLOS_PASO` to make it faster or slower.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `led[0]` | LD1 | 47 |
| `led[1]` | LD2 | 53 |
| `led[2]` | LD3 | 49 |
| `led[3]` | LD4 | 48 |
| `led[4]` | LD5 | 50 |
| `led[5]` | LD6 | 51 |
| `led[6]` | LD7 | 54 |
| `led[7]` | LD8 | 55 |

</details>
