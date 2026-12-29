# 13 · Text on an OLED

[Español](README.es.md) · [← 12](../12_escaner_i2c/README.md) · [All examples](../../README.md) · [14 →](../14_lcd_i2c/README.md)

<img src="docs/portada.png" width="600" alt="Text on an OLED">

**Level 3** · VHDL · uses I2C

## What you will see on your board

Writes two titles and a seconds counter on an SSD1306 OLED (`0x3C`).

```
 FPGAEDUDESIGN
EXPLORER LITE-1K
SEGUNDOS    0012
```

It is set up for 128×32. For a 128×64 panel, change `OLED_FILAS` in `src/placa.vhd`.

## What you learn

- Initializing an OLED over I2C.
- Drawing text with a 5×7 font stored in the FPGA.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 or later.
2. Connect the USB-C marked **JTAG**.
3. Press **Build and Program** (loads SRAM).

> [!WARNING]
> Connect the OLED with the board powered off, on the header row whose **VCC and GND** order matches your module, at **3.3 V**.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- [`contador.vhd`](src/contador.vhd)
- [`hola_oled.vhd`](src/hola_oled.vhd)
- [`i2c.vhd`](src/i2c.vhd)
- [`oled.vhd`](src/oled.vhd)
- [`pantalla.vhd`](src/pantalla.vhd)
- [`placa.vhd`](src/placa.vhd)

## State machines

`oled.vhd` · `bloque`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_bloque-oscuro.png">
  <img src="docs/fsm_oled_bloque.png" alt="oled.bloque">
</picture>

[SVG](docs/fsm_oled_bloque.svg)

`oled.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_estado-oscuro.png">
  <img src="docs/fsm_oled_estado.png" alt="oled.estado">
</picture>

[SVG](docs/fsm_oled_estado.svg)

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `scl` | I2C SCL | 28 |
| `sda` | I2C SDA | 27 |

All signals are 3.3 V.

</details>
