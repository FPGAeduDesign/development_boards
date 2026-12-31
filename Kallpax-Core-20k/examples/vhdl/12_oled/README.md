# 12 · Text on the OLED

[Español](README.es.md) · [← 11](../11_uart_rx/README.md) · [All examples](../../README.md) · [13 →](../13_adc_oled/README.md)

<img src="docs/portada.png" width="600" alt="Text on the OLED">

**Level 3** · VHDL · uses the on-board OLED (SSD1306, 128×64)

## What you will see on your board

The **OLED** shows `FPGAEDUDESIGN`, `KALLPAX` in large letters, `CORE-20K` and `CUSCO - PERU`.

## What you learn

- Talking to a display over I2C.
- Drawing 5×7 letters.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

The board labels the display `0x78`: that is address `0x3C` with the write bit appended.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2c.vhd`](src/i2c.vhd) · [`oled_texto.vhd`](src/oled_texto.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`oled.vhd`](src/oled.vhd).

## State machines

`oled.vhd` · `bloque`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_bloque-oscuro.png">
  <img src="docs/fsm_oled_bloque.png" alt="State machine oled.bloque">
</picture>

[SVG](docs/fsm_oled_bloque.svg)

`oled.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_estado-oscuro.png">
  <img src="docs/fsm_oled_estado.png" alt="State machine oled.estado">
</picture>

[SVG](docs/fsm_oled_estado.svg)

## Try it

Change the texts in `pantalla.vhd` (upper case, up to 16 letters).

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |

All signals are 3.3 V.

</details>
