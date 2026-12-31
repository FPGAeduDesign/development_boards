# 28 · BSRAM versus SDRAM

[Español](README.es.md) · [← 27](../27_ov7670_sdram/README.md) · [All examples](../../README.md) · [29 →](../29_vumetro/README.md)

<img src="docs/portada.png" width="600" alt="BSRAM versus SDRAM">

**Level 4** · VHDL · uses the OV7670 camera, the BSRAM, the SDRAM and HDMI

## What you will see on your board

The same camera with **both memories at once**: the left half comes from the BSRAM and the right half from the SDRAM. Move your hand across and compare.

| | BSRAM (left) | SDRAM (right) |
|---|---|---|
| Where it is | Blocks inside the FPGA | Separate memory, in the same package |
| Size | 828 Kbit | 64 Mbit |
| Use | Direct: a clock and the address | Needs a controller |
| Image here | 160×120, one frame | 640×480, three frames |
| When you move | It tears | It does not tear |

| Switch | Effect |
|---|---|
| SW1 up | Filters noise on the SDRAM side |
| SW2 up | Everything from the BSRAM |
| SW3 up | Everything from the SDRAM |

## What you learn

- Comparing block RAM with SDRAM.
- Seeing the effect of one or three frames.

## What you need

- **OV7670** camera with a flat 24-pin connector, in the DVP connector. Plug it in with the board off and pin 1 towards the “1” on the board.
- HDMI monitor and cable.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`a_rgb.vhd`](src/a_rgb.vhd) · [`captura.vhd`](src/captura.vhd) · [`captura_bsram.vhd`](src/captura_bsram.vhd) · [`comparador.vhd`](src/comparador.vhd) · [`empaqueta.vhd`](src/empaqueta.vhd) · [`filtro.vhd`](src/filtro.vhd) · [`gestor.vhd`](src/gestor.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`lineas.vhd`](src/lineas.vhd) · [`memoria.vhd`](src/memoria.vhd) · [`muestreo.vhd`](src/muestreo.vhd) · [`ov7670.vhd`](src/ov7670.vhd) · [`ov7670_tabla.vhd`](src/ov7670_tabla.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`reloj.vhd`](src/reloj.vhd) · [`sdram.vhd`](src/sdram.vhd) · [`serial.vhd`](src/serial.vhd) · [`tmds.vhd`](src/tmds.vhd) · [`video.vhd`](src/video.vhd) · [`bsram_vs_sdram.vhd`](src/bsram_vs_sdram.vhd).

## State machines

Repeated from other examples: `ov7670.vhd` in [example 25](../25_ov7670_gris/README.md); `filtro.vhd` and `sdram.vhd` in [example 27](../27_ov7670_sdram/README.md).

## Try it

Move the dividing line with two switches.

The camera registers follow the Linux and `esp32-camera` drivers ([credits](../../../../THIRD_PARTY_NOTICES.md)).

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
| `sw[0..2]` | SW1 to SW3 | 7 10 12 |
| `led` | LD1 | 9 |
| `cam_scl` | Camera | 131 |
| `cam_sda` | Camera | 132 |
| `cam_vsync` | Camera | 130 |
| `cam_href` | Camera | 129 |
| `cam_pclk` | Camera | 123 |
| `cam_xclk` | Camera | 126 |
| `cam_data[0..7]` | Camera | 121 119 118 120 122 124 125 128 |

All signals are 3.3 V.

</details>
