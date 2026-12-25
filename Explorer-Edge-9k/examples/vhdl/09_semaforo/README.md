# 09 · Traffic light

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

The RGB LED works as a traffic light: **green** 5 s, **yellow** 2 s and **red** 5 s. The right digit shows the seconds left. SW1 is the pedestrian button: during green, it shortens it to 2 s. It teaches **state machines**.

## States

```text
GREEN ──► YELLOW ──► RED ──► GREEN
```

## Blocks

- `control.vhd`: the state machine and the countdown.
- `divisor.vhd`: one pulse per second.
- `deco7seg.vhd`: number to segments.
- `placa.vhd`: the board clock frequency.
- `semaforo.vhd`: connects the blocks.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `peaton` | SW1 | 49 | 3.3 V |
| `rgb[0]` | Red | 16 | 1.8 V |
| `rgb[1]` | Green | 18 | 3.3 V |
| `rgb[2]` | Blue | 17 | 3.3 V |
| `seg[0]` | A | 84 | 1.8 V |
| `seg[1]` | B | 82 | 1.8 V |
| `seg[2]` | C | 80 | 1.8 V |
| `seg[3]` | D | 77 | 3.3 V |
| `seg[4]` | E | 76 | 3.3 V |
| `seg[5]` | F | 83 | 1.8 V |
| `seg[6]` | G | 81 | 1.8 V |
| `seg[7]` | dot | 79 | 1.8 V |
| `dig[0]` | DIG1 | 85 | 1.8 V |
| `dig[1]` | DIG2 | 86 | 1.8 V |
| `dig[2]` | DIG3 | 3 | 1.8 V |
| `dig[3]` | DIG4 | 4 | 1.8 V |

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).

On V1.0, SW1 shares a line with LD3: LD3 lighting up when you press it is expected.

## Try it

Change the times in `control.vhd`, or add a blinking green state.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`control.vhd` · `estado`

[![State machine control.estado](docs/fsm_control_estado.png)](docs/fsm_control_estado.svg)
