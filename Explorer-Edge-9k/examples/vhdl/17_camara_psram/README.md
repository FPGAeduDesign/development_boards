# 17 · Camera without tearing (using the PSRAM)

[Español](README.es.md) · [← 16](../16_psram/README.md) · [All examples](../../README.md) · [18 →](../18_bsram_vs_psram/README.md)

<img src="docs/portada.png" width="600" alt="Camera without tearing">

**Level 4** · VHDL · uses camera, PSRAM and HDMI

The camera of example 15, now at a real **320×240** (twice the detail) and **without tearing**, using the chip's 8 MB PSRAM.

## What you learn

- Triple frame buffering against tearing.
- Sharing one memory between a writer and a reader.

## How tearing is removed

There are **three frames** in memory: the camera writes one, the monitor shows another and the third keeps the last complete one. The screen only changes frame when it starts a new picture, and the camera never writes into the one being shown.

## What you need

- **OV2640** camera in the DVP connector (plug it with the board off).
- HDMI monitor and cable.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.
2. If colors look very wrong, raise **DIP 1**.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `muestreo.vhd`: reads the camera with the 27 MHz clock, because its PCLK does not come in on a clock pin.
- `cuadros.vhd`: the three frames and the memory sharing.
- `psram.vhd`: the controller of example 16.
- `captura.vhd` and `linea.vhd`: one-line memories between different clocks.
- `ov2640.vhd`, `ov2640_tabla.vhd`, `i2c.vhd`: set up the camera.
- `video.vhd`, `tmds.vhd`, `serial.vhd`, `reloj.vhd`: HDMI output.
- `camara_psram.vhd`: connects the blocks.

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`cuadros.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_cuadros_estado-oscuro.png">
  <img src="docs/fsm_cuadros_estado.png" alt="State machine cuadros.estado">
</picture>

[SVG](docs/fsm_cuadros_estado.svg)

`ov2640.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_ov2640_estado-oscuro.png">
  <img src="docs/fsm_ov2640_estado.png" alt="State machine ov2640.estado">
</picture>

[SVG](docs/fsm_ov2640_estado.svg)

`psram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_psram_estado-oscuro.png">
  <img src="docs/fsm_psram_estado.png" alt="State machine psram.estado">
</picture>

[SVG](docs/fsm_psram_estado.svg)

## Limitations

- 320×240 picture scaled to 640×480.
- The monitor runs at 60 Hz and the camera at 34 frames per second: some frames are shown twice.
- Live view only: no photos or video are saved.

Credits: the PSRAM controller comes from Takayuki Nagata's [psram_controller](https://github.com/takayuki-nagata/psram_controller) (MIT) and the camera registers from Sipeed's `camera_hdmi` example.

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
