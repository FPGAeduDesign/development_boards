# 01 · Switches → LEDs

[Español](README.es.md) · [All examples](../../README.md) · [02 →](../02_compuertas/README.md)

<img src="docs/portada.png" width="600" alt="Switches → LEDs">

**Level 1** · VHDL · uses DIP switches and LEDs

Each DIP switch turns on its LED. It is the first project: it checks that the board, the tools and programming work.

## What you learn

- Connecting inputs to outputs in VHDL.
- Running the whole flow: build and load the board.

## How to use it

1. Open this folder in VS Code with the **FPGAeduDesign HDL Workbench** extension.
2. Press **Build and Program** (loads SRAM: lost on power-off).
3. Move the switches: DIP 1 to 4 light LD1 to LD4.

The extension keeps the pins the design does not use turned off.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `sw[0]` | DIP 1 | 11 | 1.8 V |
| `sw[1]` | DIP 2 | 13 | 1.8 V |
| `sw[2]` | DIP 3 | 14 | 1.8 V |
| `sw[3]` | DIP 4 | 15 | 1.8 V |
| `led[0]` | LD1 | 47 | 3.3 V |
| `led[1]` | LD2 | 53 | 3.3 V |
| `led[2]` | LD3 | 49 | 3.3 V |
| `led[3]` | LD4 | 48 | 3.3 V |

</details>
