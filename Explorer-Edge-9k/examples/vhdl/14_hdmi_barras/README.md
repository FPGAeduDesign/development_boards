# 14 · HDMI: color bars

[Español](README.es.md) · [← 13](../13_flash_spi/README.md) · [All examples](../../README.md) · [15 →](../15_camara_hdmi/README.md)

<img src="docs/portada.png" width="600" alt="HDMI: color bars">

**Level 4** · VHDL · uses HDMI

Generates a **640×480 at 60 Hz** picture with eight color bars. It teaches how video is made: pixel and line counters, **TMDS** encoding and serial transmission.

## What you learn

- Pixel and line counters.
- TMDS encoding and serial output.

## What you need

A monitor or TV with HDMI input and its cable.

## How to use it

1. Plug in the HDMI cable.
2. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.

From left to right you should see: white, yellow, cyan, green, magenta, red, blue and black.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `video.vhd`: counts pixels and lines and makes the sync pulses.
- `barras.vhd`: picks the color from the column.
- `tmds.vhd`: encodes each 8-bit color into 10 bits.
- `serial.vhd`: sends the 10 bits on a differential pair (Gowin specific).
- `reloj.vhd`: 126 MHz and 25.2 MHz from 27 MHz (Gowin specific).
- `hdmi_barras.vhd`: connects the blocks.

## Porting to another board

Change `pins.cst` and, if the clock is not 27 MHz, the PLL dividers in `reloj.vhd`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `tmds_clk_p` / `_n` | HDMI CK | 69 / 68 | 3.3 V |
| `tmds_data_p[0]` / `_n` | HDMI D0 | 71 / 70 | 3.3 V |
| `tmds_data_p[1]` / `_n` | HDMI D1 | 73 / 72 | 3.3 V |
| `tmds_data_p[2]` / `_n` | HDMI D2 | 75 / 74 | 3.3 V |

</details>
