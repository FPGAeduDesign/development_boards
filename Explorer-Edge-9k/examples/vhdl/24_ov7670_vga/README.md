# 24 · OV7670 camera at 640×480

[Español](README.es.md) · [← 23](../23_ov7670_color/README.md) · [All examples](../../README.md)

<img src="docs/portada.png" width="600" alt="OV7670 camera at 640×480">

**Level 4** · VHDL · uses the OV7670 camera, PSRAM and HDMI

## What you will see

The camera picture in color on the monitor, at **640×480** and over 30 frames per second, without tearing. Each dot on the monitor is a real camera pixel.

| Switch | Effect |
|---|---|
| DIP 1 up | Black and white |

## What you learn

- Working out how much data per second a video needs.
- Speeding up a memory: a faster clock and longer bursts.

## What you need

- **OV7670** camera with flat connector (24 pins), in the DVP connector. Plug it with the board off and pin 1 towards the “1” on the board.
- HDMI monitor and cable.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode).
2. Plug in the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

If the picture is blurry, turn the lens gently: it is focused by hand.

## The challenge: memory speed

| Who uses the PSRAM | Data per second |
|---|---|
| Monitor: 640×480, 2 bytes, 60 times per second | 37 MB/s |
| Camera, while sending a line | 22 MB/s |
| **Needed** | **about 60 MB/s** |
| Controller of example 23 | 26 MB/s |
| **Controller of this example** | **84 MB/s** |

- **Clock:** from 27 to 54 MHz.
- **Bursts:** each memory command spends about 35 cycles around the data. With 64 words per command instead of 16, that cost is better shared. The memory starts with 16-word bursts: `psram.vhd` changes its CR0 register at power-up.
- **Reading:** at 54 MHz the data takes almost one cycle to come back, so it is taken half a cycle later.

The 84 MB/s were measured on the board, writing and reading the 8 MB without errors.

## In the simulation

![Testbench waveforms](docs/ondas.png)

`tb_ov7670_vga.vhd` checks that every pixel reaches its place and that no picture mixes two frames; `tb_yuv_rgb.vhd` compares the conversion with the exact formula.

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `ov7670.vhd`, `ov7670_tabla.vhd`, `i2c.vhd`: set up the camera.
- `muestreo.vhd`: reads the camera at 54 MHz, because its PCLK does not come in on a clock pin.
- `captura.vhd`: separates brightness and color (YUV), and stores the pixels in pairs.
- `yuv_rgb.vhd`: converts to RGB565, as in [example 23](../23_ov7670_color/README.md).
- `cuadros.vhd`, `psram.vhd`, `linea.vhd`: the three frames in PSRAM, with 64-word bursts.
- `reloj_mem.vhd`: makes the 54 MHz clock.
- `video.vhd`, `tmds.vhd`, `serial.vhd`, `reloj.vhd`: HDMI output.
- `ov7670_vga.vhd`: connects the blocks.

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`cuadros.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_cuadros_estado-oscuro.png">
  <img src="docs/fsm_cuadros_estado.png" alt="State machine cuadros.estado">
</picture>

[SVG](docs/fsm_cuadros_estado.svg)

`ov7670.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_ov7670_estado-oscuro.png">
  <img src="docs/fsm_ov7670_estado.png" alt="State machine ov7670.estado">
</picture>

[SVG](docs/fsm_ov7670_estado.svg)

`psram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_psram_estado-oscuro.png">
  <img src="docs/fsm_psram_estado.png" alt="State machine psram.estado">
</picture>

[SVG](docs/fsm_psram_estado.svg)

## Limitations

- The monitor runs at 60 Hz: each camera frame is shown about twice.
- Sensor grain is visible in low light.
- Live view only: no photos or video are saved.

Credits: the PSRAM controller comes from Takayuki Nagata's [psram_controller](https://github.com/takayuki-nagata/psram_controller) (MIT) and the camera registers are based on [esp32-camera](https://github.com/espressif/esp32-camera) (MIT).

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw` | DIP 1 | 11 | 1.8 V |
| `cam_xclk` | XCLK | 33 | 3.3 V |
| `cam_pclk` | PCLK | 30 | 3.3 V |
| `cam_vsync` / `cam_href` | VSYNC / HREF | 36 / 35 | 3.3 V |
| `cam_scl` / `cam_sda` | SIO_CLK / SIO_DAT | 37 / 38 | 3.3 V |
| `cam_data[0..7]` | PDATA2..PDATA9 | 28,26,25,27,29,31,32,34 | 3.3 V |
| `tmds_*` | HDMI | 68–75 | 3.3 V |
| `*_psram_*` | PSRAM (internal) | `IOL…` | 1.8 V |

</details>
