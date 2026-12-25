# 18 · BSRAM versus PSRAM

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

The same camera with **both memories at once**, in one picture: the left half comes from BSRAM and the right half from PSRAM. Move your hand from one side to the other and compare.

| | BSRAM (left) | PSRAM (right) |
|---|---|---|
| Where it is | Blocks inside the FPGA | 8 MB memory in the same chip |
| Size | 468 Kbit | 64 Mbit |
| Use | Direct: a clock and the address | Needs a controller |
| Picture here | 160×120, one frame | 320×240, three frames |
| When you move | Tearing | No tearing |

## Switches

| DIP | Effect |
|---|---|
| 2 and 3 down | Split screen |
| 2 up | All from BSRAM |
| 3 up | All from PSRAM |
| 1 up | Fixes colors if they look very wrong |

## Blocks

- BSRAM path: `captura_bsram.vhd`, `memoria.vhd` (example 15).
- PSRAM path: `cuadros.vhd`, `captura.vhd`, `linea.vhd`, `psram.vhd` (example 17).
- `muestreo.vhd`: reads the camera with the 27 MHz clock, because its PCLK does not come in on a clock pin.
- `comparador.vhd`: picks the side and draws the labels.
- `bsram_vs_psram.vhd`: connects the blocks.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `sw[0..2]` | DIP 1 to 3 | 11, 13, 14 | 1.8 V |
| `clk` | 27 MHz | 52 | 3.3 V |
| `cam_xclk` | XCLK | 33 | 3.3 V |
| `cam_pclk` | PCLK | 30 | 3.3 V |
| `cam_vsync` / `cam_href` | VSYNC / HREF | 36 / 35 | 3.3 V |
| `cam_scl` / `cam_sda` | SIO_CLK / SIO_DAT | 37 / 38 | 3.3 V |
| `cam_data[0..7]` | PDATA2..PDATA9 | 28,26,25,27,29,31,32,34 | 3.3 V |
| `tmds_*` | HDMI | 68–75 | 3.3 V |
| `*_psram_*` | PSRAM (internal) | `IOL…` | 1.8 V |

## How to use it

With the **OV2640** camera in the DVP connector and the HDMI monitor, open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.

Credits: PSRAM controller by [Takayuki Nagata](https://github.com/takayuki-nagata/psram_controller) (MIT); camera registers from Sipeed's `camera_hdmi` example.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`cuadros.vhd` · `estado`

[![State machine cuadros.estado](docs/fsm_cuadros_estado.png)](docs/fsm_cuadros_estado.svg)

`ov2640.vhd` · `estado`

[![State machine ov2640.estado](docs/fsm_ov2640_estado.png)](docs/fsm_ov2640_estado.svg)

`psram.vhd` · `estado`

[![State machine psram.estado](docs/fsm_psram_estado.png)](docs/fsm_psram_estado.svg)
