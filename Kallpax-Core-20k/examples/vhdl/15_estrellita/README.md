# 15 · Twinkle, Twinkle

[Español](README.es.md) · [← 14](../14_tono/README.md) · [All examples](../../README.md) · [16 →](../16_uart_teclas/README.md)

<img src="docs/portada.png" width="600" alt="Twinkle, Twinkle">

**Level 3** · VHDL · uses the amplifier, the UART and the LEDs

## What you will see on your board

It plays “Twinkle, Twinkle, Little Star” in a loop. Each LED is the note playing: **LD1** C, **LD2** D, and so on. You can also hear it without a speaker: the board sends the sound to the PC over the UART.

> [!NOTE]
> Tested with the sound that reaches the PC. Still to be tried with a speaker on the board.

## What you learn

- Storing a song in a table.
- Sending the same sound to two outputs.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).
4. To hear it on the PC (Linux), run `python3 pc/escuchar.py`. If it cannot find the board, give it the port: `python3 pc/escuchar.py /dev/ttyUSB1`.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2s.vhd`](src/i2s.vhd) · [`melodia.vhd`](src/melodia.vhd) · [`placa.vhd`](src/placa.vhd) · [`sonido.vhd`](src/sonido.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`estrellita.vhd`](src/estrellita.vhd).

## Try it

Write another song in `melodia.vhd`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `tx` | UART, to the PC | 4 |
| `bclk` | MAX98357A amplifier | 46 |
| `lrclk` | MAX98357A amplifier | 45 |
| `din` | MAX98357A amplifier | 47 |
| `sd_mode` | MAX98357A amplifier | 48 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
