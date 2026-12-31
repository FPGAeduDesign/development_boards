# 16 · Piano from the PC

[Español](README.es.md) · [← 15](../15_estrellita/README.md) · [All examples](../../README.md) · [17 →](../17_hdmi_barras/README.md)

<img src="docs/portada.png" width="600" alt="Piano from the PC">

**Level 3** · VHDL · uses the UART, the amplifier and the LEDs

## What you will see on your board

Keys **1** to **8** on the PC play the notes from C to C. The board returns the sound over the same UART and lights the LED of the note.

> [!NOTE]
> Checked in simulation. Still to be tried on the board with a speaker.

## What you learn

- Receiving commands and sending audio at the same time.
- Timing each note.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).
4. On the PC (Linux), run `python3 pc/teclado.py` and press keys 1 to 8. The `q` key quits.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2s.vhd`](src/i2s.vhd) · [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`sonido.vhd`](src/sonido.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`uart_teclas.vhd`](src/uart_teclas.vhd).

## Try it

Make the notes longer with `CICLOS_NOTA`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `rx` | UART, from the PC | 3 |
| `tx` | UART, to the PC | 4 |
| `bclk` | MAX98357A amplifier | 46 |
| `lrclk` | MAX98357A amplifier | 45 |
| `din` | MAX98357A amplifier | 47 |
| `sd_mode` | MAX98357A amplifier | 48 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
