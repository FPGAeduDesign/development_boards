# 22 · Flash memory

[Español](README.es.md) · [← 21](../21_sdram/README.md) · [All examples](../../README.md) · [25 →](../25_ov7670_gris/README.md)

<img src="docs/portada.png" width="600" alt="Flash memory">

**Level 3** · VHDL · uses the SPI flash, the OLED, S1, the UART and the LEDs

## What you will see on your board

The **OLED** shows (in Spanish) the flash identifier, its size, its unique number and its first bytes. The LEDs show the manufacturer code. **S1** reads again. It **never writes** to the flash.

## What you learn

- Sending commands to an SPI memory.
- Recognizing a chip by its identifier.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

The manufacturer may change between batches: `68` is Boya and `EF` is Winbond. `17` means 8 MB.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2c.vhd`](src/i2c.vhd) · [`lector.vhd`](src/lector.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`spi.vhd`](src/spi.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`flash.vhd`](src/flash.vhd).

## State machines

`lector.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_lector_estado-oscuro.png">
  <img src="docs/fsm_lector_estado.png" alt="State machine lector.estado">
</picture>

[SVG](docs/fsm_lector_estado.svg)

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Read another address by changing it in `lector.vhd`.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `btn` | S1 | 34 |
| `rx` | UART, from the PC | 3 |
| `tx` | UART, to the PC | 4 |
| `flash_sclk` | SPI flash | 93 |
| `flash_cs_n` | SPI flash | 94 |
| `flash_mosi` | SPI flash | 95 |
| `flash_miso` | SPI flash | 96 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
