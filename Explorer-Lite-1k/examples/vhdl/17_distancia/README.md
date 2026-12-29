# 17 · Ultrasonic ruler

[Español](README.es.md) · [← 16](../16_oled_sh1106/README.md) · [All examples](../../README.md) · [18 →](../18_distancia_oled/README.md)

<img src="docs/portada.png" width="600" alt="Ultrasonic ruler">

**Level 3** · VHDL · uses an HC-SR04 sensor and the display

## What you will see on your board

The display shows the distance in centimeters with one decimal, such as `025.7`. `000.0` means the sensor is not answering.

## Connecting the sensor

Straight into the LCD header, sensors facing away from the board. The FPGA itself powers it:

| HC-SR04 | `Vcc` | `Trig` | `Echo` | `Gnd` |
|---|---|---|---|---|
| Pin | **40** | 41 | 42 | **43** |

> [!CAUTION]
> An FPGA pin is not a power supply. This was tested with an **RCWL-9610A** module, which runs at 3.3 V and draws little. **Do not use a 5 V only HC-SR04** and do not plug it in backwards: you can damage the board. The safe way is to wire `Vcc` to 3V3 and `Gnd` to GND, keeping `Trig` on 41 and `Echo` on 42.

## Accuracy

It shows **tenths of a centimeter** and the median of the last three readings, to drop a stray one. The decimal is resolution, not accuracy: expect about ±1 cm, depending on the object angle and temperature (20 °C assumed). To calibrate, compare with a ruler and adjust `CICLOS_PASO`.

## What you learn

- Triggering a sensor and timing its echo.
- Counting in BCD directly in millimeters, with no division.
- Median-of-three filtering.
- Reusing the display from earlier examples.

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

- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`display.vhd`](src/display.vhd)
- [`distancia.vhd`](src/distancia.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`filtro.vhd`](src/filtro.vhd)
- [`medidor.vhd`](src/medidor.vhd)
- [`placa.vhd`](src/placa.vhd)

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
| `seg[0]` | A | 34 |
| `seg[1]` | B | 32 |
| `seg[2]` | C | 30 |
| `seg[3]` | D | 29 |
| `seg[4]` | E | 28 |
| `seg[5]` | F | 33 |
| `seg[6]` | G | 31 |
| `seg[7]` | dot | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |

All signals are 3.3 V.

</details>
