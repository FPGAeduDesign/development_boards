# 29 · Music level meter

[Español](README.es.md) · [← 28](../28_bsram_vs_sdram/README.md) · [All examples](../../README.md)

<img src="docs/portada.png" width="600" alt="Music level meter">

**Level 3** · VHDL · uses the PCM1808 converter, the amplifier, the switches, the LEDs and the UART

## What you will see on your board

Connect the music from your laptop to the board: the LED bar, **LD1** to **LD8**, goes up and down with the volume. With **SW1** up, the music plays on the speaker.

| SW3 | SW2 | Speaker volume |
|---|---|---|
| down | down | × 1 |
| down | up | × 2 |
| up | down | × 4 |
| up | up | × 8 |

## What you learn

- Receiving audio over I2S and generating its clocks.
- Measuring the level of a signal.
- Raising the volume without going over the limit.

## What you need

- 3.5 mm auxiliary cable, from the laptop's headphone output to the board's jack.
- Bare 4 to 16 Ω speaker on the red **SPK** connector (optional).

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).
4. Play music with the laptop volume at half and raise **SW1**.
5. Without a speaker, hear it on another PC (Linux) with `python3 pc/escuchar.py`. If it cannot find the board, give it the port: `python3 pc/escuchar.py /dev/ttyUSB1`.

> [!WARNING]
> Connect only a bare speaker to **SPK**: no headphones and no self-powered speaker, because neither of its two wires is ground.

The PCM1808 must be in slave mode and I2S format (jumpers **J2**, **J3** and **J4**). In master mode, it and the FPGA would drive the same wires.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`entrada_i2s.vhd`](src/entrada_i2s.vhd) · [`nivel.vhd`](src/nivel.vhd) · [`placa.vhd`](src/placa.vhd) · [`promedio.vhd`](src/promedio.vhd) · [`salida_i2s.vhd`](src/salida_i2s.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`volumen.vhd`](src/volumen.vhd) · [`vumetro.vhd`](src/vumetro.vhd).

## Try it

Make the LEDs show only the left channel.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `scki` | PCM1808 converter | 51 |
| `bck` | PCM1808 converter | 50 |
| `lrck` | PCM1808 converter | 52 |
| `dout` | PCM1808 converter | 49 |
| `sw[0..2]` | SW1 to SW3 | 7 10 12 |
| `bclk` | MAX98357A amplifier | 46 |
| `lrclk` | MAX98357A amplifier | 45 |
| `din` | MAX98357A amplifier | 47 |
| `sd_mode` | MAX98357A amplifier | 48 |
| `tx` | UART, to the PC | 4 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
