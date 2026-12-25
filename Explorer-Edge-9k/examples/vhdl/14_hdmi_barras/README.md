# 14 · HDMI: color bars

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

Generates a **640×480 at 60 Hz** picture with eight color bars. It teaches how video is made: pixel and line counters, **TMDS** encoding and serial transmission.

## What you need

A monitor or TV with HDMI input and its cable.

## Blocks

- `video.vhd`: counts pixels and lines and makes the sync pulses.
- `barras.vhd`: picks the color from the column.
- `tmds.vhd`: encodes each 8-bit color into 10 bits.
- `serial.vhd`: sends the 10 bits on a differential pair (Gowin specific).
- `reloj.vhd`: 126 MHz and 25.2 MHz from 27 MHz (Gowin specific).
- `hdmi_barras.vhd`: connects the blocks.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `tmds_clk_p` / `_n` | HDMI CK | 69 / 68 | 3.3 V |
| `tmds_data_p[0]` / `_n` | HDMI D0 | 71 / 70 | 3.3 V |
| `tmds_data_p[1]` / `_n` | HDMI D1 | 73 / 72 | 3.3 V |
| `tmds_data_p[2]` / `_n` | HDMI D2 | 75 / 74 | 3.3 V |

## How to use it

1. Plug in the HDMI cable.
2. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.

From left to right you should see: white, yellow, cyan, green, magenta, red, blue and black.

## Porting to another board

Change `pins.cst` and, if the clock is not 27 MHz, the PLL dividers in `reloj.vhd`.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)
