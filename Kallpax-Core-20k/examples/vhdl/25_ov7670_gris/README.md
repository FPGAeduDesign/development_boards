# 25 · Grayscale camera

[Español](README.es.md) · [← 22](../22_flash/README.md) · [All examples](../../README.md) · [26 →](../26_ov7670_color/README.md)

<img src="docs/portada.png" width="600" alt="Grayscale camera">

**Level 4** · VHDL · uses the OV7670 camera, the BSRAM and HDMI

## What you will see on your board

The monitor shows what the camera sees in black and white, at **320×240** and 30 frames per second. **LD1** blinks if an image arrives.

| Switch | Effect |
|---|---|
| SW1 up | Uses the other byte of each pixel (the color), to compare |
| SW2 up | Removes horizontal noise lines |

## What you learn

- Configuring an image sensor.
- Storing a frame in block RAM.
- Reducing noise by averaging and with a median.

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

Files: [`captura.vhd`](src/captura.vhd) · [`filtro.vhd`](src/filtro.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`memoria.vhd`](src/memoria.vhd) · [`muestreo.vhd`](src/muestreo.vhd) · [`ov7670.vhd`](src/ov7670.vhd) · [`ov7670_tabla.vhd`](src/ov7670_tabla.vhd) · [`placa.vhd`](src/placa.vhd) · [`reloj.vhd`](src/reloj.vhd) · [`serial.vhd`](src/serial.vhd) · [`tmds.vhd`](src/tmds.vhd) · [`video.vhd`](src/video.vhd) · [`ov7670_gris.vhd`](src/ov7670_gris.vhd).

## State machines

`filtro.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_filtro_estado-oscuro.png">
  <img src="docs/fsm_filtro_estado.png" alt="State machine filtro.estado">
</picture>

[SVG](docs/fsm_filtro_estado.svg)

`ov7670.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_ov7670_estado-oscuro.png">
  <img src="docs/fsm_ov7670_estado.png" alt="State machine ov7670.estado">
</picture>

[SVG](docs/fsm_ov7670_estado.svg)

## Try it

Show the image as a negative.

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
| `sw[0..1]` | SW1 to SW2 | 7 10 |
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
