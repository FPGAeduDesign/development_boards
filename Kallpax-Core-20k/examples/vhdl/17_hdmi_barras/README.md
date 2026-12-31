# 17 · HDMI: color bars

[Español](README.es.md) · [← 16](../16_uart_teclas/README.md) · [All examples](../../README.md) · [18 →](../18_microsd/README.md)

<img src="docs/portada.png" width="600" alt="HDMI: color bars">

**Level 4** · VHDL · uses the HDMI output

## What you will see on your board

Eight color bars on the monitor: 640×480 at 60 Hz.

## What you learn

- Counting pixels and lines to form an image.
- Encoding and sending video at 250 Mbit/s per channel.

## What you need

- HDMI monitor and cable.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

The D0 pair uses an emulated differential output (`ELVDS_OBUF`): in this package its pins are not true LVDS.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`barras.vhd`](src/barras.vhd) · [`placa.vhd`](src/placa.vhd) · [`reloj.vhd`](src/reloj.vhd) · [`serial.vhd`](src/serial.vhd) · [`tmds.vhd`](src/tmds.vhd) · [`video.vhd`](src/video.vhd) · [`hdmi_barras.vhd`](src/hdmi_barras.vhd).

## Try it

Draw a square in the center.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `tmds_clk_p` | HDMI | 134 |
| `tmds_clk_n` | HDMI | 133 |
| `tmds_data_p[0..2]` | HDMI | 136 138 140 |
| `tmds_data_n[0..2]` | HDMI | 135 137 139 |

All signals are 3.3 V.

</details>
