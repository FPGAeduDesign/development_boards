# 16 · 1.3" OLED

[Español](README.es.md) · [← 15](../15_teclado/README.md) · [All examples](../../README.md) · [17 →](../17_distancia/README.md)

<img src="docs/portada.png" width="600" alt="1.3" OLED">

**Level 3** · VHDL · uses I2C and a 1.3" OLED (128×64, SH1106)

## What you will see on your board

Two titles, a seconds counter and a bar that grows with it.

<img src="docs/foto.jpg" width="600" alt="The OLED on the Explorer Lite-1k">

## Connecting it

Straight into the I2C header, on the **`GND 3V3 SCL SDA`** row, matching the module pins `GND VCC SCL SDA`.

> [!WARNING]
> Plug it in with the board powered off and check the **VCC and GND** order of your module: they are not all the same.

## Rotating the image

Depending on how it is mounted the image may come out upside down. One line in [`src/placa.vhd`](src/placa.vhd) fixes it:

```vhdl
constant OLED_GIRADA : boolean := true;    -- rotates the image 180°
```

The controller itself does the rotation: two setup commands change (`A1`→`A0` for columns, `C8`→`C0` for rows), with no extra FPGA logic.

| `OLED_GIRADA = false` | `OLED_GIRADA = true` |
|---|---|
| <img src="docs/foto_sin_girar.jpg" width="400" alt="Upside-down image"> | <img src="docs/foto.jpg" width="400" alt="Upright image"> |

## How it differs from the 0.91" one

Example [13](../13_oled/README.md) uses an SSD1306. The SH1106 does not move to the next page by itself: each one must be selected (`B0` to `B7`), and its memory is 132 columns wide, so the image starts at column 2.

## What you learn

- Porting a design to another display controller.
- Writing an OLED page by page.
- Configuring the hardware with a constant.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 or later.
2. Connect the USB-C marked **JTAG**.
3. Press **Build and Program** (loads SRAM).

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
