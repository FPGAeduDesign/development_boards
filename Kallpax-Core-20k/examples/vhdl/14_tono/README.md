# 14 · Note keyboard

[Español](README.es.md) · [← 13](../13_adc_oled/README.md) · [All examples](../../README.md) · [15 →](../15_estrellita/README.md)

<img src="docs/portada.png" width="600" alt="Note keyboard">

**Level 3** · VHDL · uses the MAX98357A amplifier, the switches and the LEDs

## What you will see on your board

Each switch is a note: **SW1** is C, up to **SW8**, the next C. If several are up, the lowest number plays. With all down, the amplifier turns off.

> [!NOTE]
> Checked in simulation. Still to be tried on the board with a speaker.

## What you learn

- Generating a frequency with a phase accumulator.
- Sending audio over I2S.

## What you need

- 4 or 8 Ω speaker on the red **SPK** connector.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

> [!WARNING]
> Start with the default volume (`VOLUMEN` in `tono.vhd`) and raise it little by little.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2s.vhd`](src/i2s.vhd) · [`placa.vhd`](src/placa.vhd) · [`tono.vhd`](src/tono.vhd).

## Try it

Replace the square wave with a triangle wave.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `sw[0..7]` | SW1 to SW8 | 7 10 12 23 25 27 29 32 |
| `bclk` | MAX98357A amplifier | 46 |
| `lrclk` | MAX98357A amplifier | 45 |
| `din` | MAX98357A amplifier | 47 |
| `sd_mode` | MAX98357A amplifier | 48 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
