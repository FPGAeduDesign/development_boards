# 13 · SPI Flash

[Español](README.es.md) · [← 12](../12_adc_oled/README.md) · [All examples](../../README.md) · [14 →](../14_hdmi_barras/README.md)

<img src="docs/portada.png" width="600" alt="SPI flash">

**Level 3** · VHDL · uses SPI flash, DIP and display

Reads the external Flash memory and shows its answer in hexadecimal. It teaches **SPI**: a clock, one wire out, one wire back and a chip select. **Read only**: it never writes or erases the memory.

| DIP 1 | DIP 2 | The display shows |
|---|---|---|
| OFF | OFF | Manufacturer and chip type |
| OFF | ON | Capacity |
| ON | OFF | Memory bytes 0 and 1 |
| ON | ON | Bytes 2 and 3 |

## What you learn

- The SPI protocol.
- Organizing a read as a state machine.

## How to use it

1. Open this folder in VS Code with **FPGAeduDesign HDL Workbench**.
2. Press **Build and Program** (loads SRAM).
3. Change DIP 1 and DIP 2.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `spi.vhd`: sends and receives one byte.
- `lector.vhd`: the Flash commands.
- `display.vhd` and `deco7seg.vhd`: four hexadecimal digits.
- `divisor.vhd`, `placa.vhd`, `flash_spi.vhd`.

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`lector.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_lector_estado-oscuro.png">
  <img src="docs/fsm_lector_estado.png" alt="State machine lector.estado">
</picture>

[SVG](docs/fsm_lector_estado.svg)

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw[0]` | DIP 1 | 11 | 1.8 V |
| `sw[1]` | DIP 2 | 13 | 1.8 V |
| `flash_clk` | Flash MCLK | 59 | 3.3 V |
| `flash_cs` | Flash MCS | 60 | 3.3 V |
| `flash_mosi` | Flash MOSI | 61 | 3.3 V |
| `flash_miso` | Flash MISO | 62 | 3.3 V |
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

</details>
