# 20 · Camera at 720p

[Español](README.es.md) · [← 19](../19_microsd/README.md) · [All examples](../../README.md) · [22 →](../22_escaner_i2c/README.md)

<img src="docs/portada.png" width="600" alt="720p camera">

**Level 4** · VHDL · uses camera, PSRAM and HDMI at 720p

The camera on a **1280×720 at 60 Hz** monitor, without tearing. The camera picture is 320×240, scaled **×3** (960×720), with black bars on both sides.

**Note:** 720p is the output resolution; the detail is still that of 320×240. Showing real 1280×720 needs about 110 MB/s and this memory gives about 26.

## What you learn

- Generating 1280×720 video.
- Locking the display to the camera to hide noise.

## What changes from example 17

- `muestreo.vhd`: reads the camera with the 27 MHz clock, because its PCLK does not come in on a clock pin.
- `reloj.vhd`: 75.6 MHz pixel clock and 378 MHz for serial output.
- `video.vhd`: 1280×720 timing, locked to the camera.
- `escala.vhd`: repeats every pixel and line three times.
- `tmds.vhd`: six stages, to reach that speed.
- The three frames in PSRAM are the same.

## How to use it

With the **OV2640** camera in the DVP connector and an HDMI monitor that accepts 720p, open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**. **DIP 1** fixes the colors if they look very wrong.

Credits: PSRAM controller by [Takayuki Nagata](https://github.com/takayuki-nagata/psram_controller) (MIT); camera registers from Sipeed's `camera_hdmi` example.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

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

## Why it does not use the standard 74.25 MHz

HDMI signals switch very fast and put some noise into the camera. With standard timing that noise showed up as **horizontal stripes**. The fix is to make two monitor lines (2 × 1666 pixels at 75.6 MHz) last exactly as long as one camera line (1190 cycles of 27 MHz): the noise falls the same way on every row and the stripes disappear.

## Limitations

- On plain bright backgrounds you may see thin moving horizontal lines, a bit more than at 480p. It is noise the camera picks up from the HDMI output; locking the timing reduces it but does not remove it.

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
