# 15 · OV2640 camera on a monitor

[Español](README.es.md) · [← 14](../14_hdmi_barras/README.md) · [All examples](../../README.md) · [16 →](../16_psram/README.md)

<img src="docs/portada.png" width="600" alt="Camera on the monitor">

**Level 4** · VHDL · uses OV2640 camera and HDMI

Shows on the monitor what the camera sees. The camera delivers 320×240 at 34 frames per second; the FPGA keeps 1 of every 2 pixels (**160×120 in color**) and scales it back to 640×480, so it looks blocky. It teaches sensor setup, block memory and joining **two clocks**.

## What you learn

- Configuring a sensor over I2C.
- Joining two clocks with block RAM.

## What you need

- **OV2640** camera with a 24-pin connector, in the DVP connector (plug it with the board off).
- HDMI monitor and cable.

## Something you will notice

When something moves fast (your hand, for example) it looks **cut or shifted along a band**. This is *tearing*: the camera writes the new frame into memory while the screen is still reading it, so one picture holds two different moments.

Two or three **frame buffers** avoid it (one is written while another is shown). They do not fit here: one frame already uses 19 of the 26 RAM blocks of the chip.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.
2. Wait a second: the camera sets itself up.
3. If colors look very wrong, raise **DIP 1**.

The camera registers come from Sipeed's `camera_hdmi` example (TangNano-4K-example).

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `muestreo.vhd`: reads the camera with the 27 MHz clock, because its PCLK does not come in on a clock pin.
- `ov2640.vhd` + `ov2640_tabla.vhd` + `i2c.vhd`: set up the camera.
- `captura.vhd`: receives the pixels.
- `memoria.vhd`: one frame; the camera writes and the screen reads.
- `video.vhd`, `tmds.vhd`, `serial.vhd`, `reloj.vhd`: the HDMI output of example 14.
- `camara_hdmi.vhd`: connects the blocks.

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`ov2640.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_ov2640_estado-oscuro.png">
  <img src="docs/fsm_ov2640_estado.png" alt="State machine ov2640.estado">
</picture>

[SVG](docs/fsm_ov2640_estado.svg)

## Limitations

- The real picture is **160×120** scaled up: it looks blocky.
- Fast movement causes tearing.
- It cannot take photos or record video: live view only.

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

</details>
