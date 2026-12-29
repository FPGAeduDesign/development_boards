# 18 · Ruler on an OLED

[Español](README.es.md) · [← 17](../17_distancia/README.md) · [All examples](../../README.md)

<img src="docs/portada.png" width="600" alt="Ruler on an OLED">

**Level 3** · VHDL · uses an HC-SR04 sensor and a 1.3" OLED (SH1106)

## What you will see on your board

The OLED shows the distance in large characters and a bar that grows one dot per centimeter, up to 100.

<img src="docs/foto.jpg" width="600" alt="The OLED ruler on the Explorer Lite-1k">

## Connecting the sensor

Straight into the LCD header, sensors facing away from the board. The FPGA itself powers it:

| HC-SR04 | `Vcc` | `Trig` | `Echo` | `Gnd` |
|---|---|---|---|---|
| Pin | **40** | 41 | 42 | **43** |

> [!CAUTION]
> An FPGA pin is not a power supply. This was tested with an **RCWL-9610A** module, which runs at 3.3 V and draws little. **Do not use a 5 V only HC-SR04** and do not plug it in backwards: you can damage the board. The safe way is to wire `Vcc` to 3V3 and `Gnd` to GND, keeping `Trig` on 41 and `Echo` on 42.

The OLED goes on the I2C header, row `GND 3V3 SCL SDA`, as in [example 16](../16_oled_sh1106/README.md). Plug it in **before** programming: it is only set up at start.

## Accuracy

It shows **tenths of a centimeter** and the median of the last three readings, to drop a stray one. The decimal is resolution, not accuracy: expect about ±1 cm, depending on the object angle and temperature (20 °C assumed). To calibrate, compare with a ruler and adjust `CICLOS_PASO`.

## What you learn

- Joining two examples: the meter from [17](../17_distancia/README.md) and the display from 16.
- Drawing double-size characters.
- Drawing a proportional bar.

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

- [`distancia_oled.vhd`](src/distancia_oled.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`filtro.vhd`](src/filtro.vhd)
- [`i2c.vhd`](src/i2c.vhd)
- [`medidor.vhd`](src/medidor.vhd)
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
| `vcc` | HC-SR04 Vcc | 40 |
| `disparo` | HC-SR04 Trig | 41 |
| `eco` | HC-SR04 Echo | 42 |
| `gnd` | HC-SR04 Gnd | 43 |
| `scl` | I2C SCL | 28 |
| `sda` | I2C SDA | 27 |

All signals are 3.3 V.

</details>
