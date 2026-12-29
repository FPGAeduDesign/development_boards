# 12 · I2C scanner

[Español](README.es.md) · [← 11](../11_uart_rx/README.md) · [All examples](../../README.md) · [13 →](../13_oled/README.md)

<img src="docs/portada.png" width="600" alt="I2C scanner">

**Level 3** · VHDL · uses I2C and the UART

## What you will see on your board

It asks every address from `0x08` to `0x77` who is connected and reports it over the serial port (115200) every two seconds:

```
Bus I2C (SCL 28, SDA 27)
  0x3C  OLED SSD1306
```

It is the first thing to try when a display or sensor does not answer. The name is guessed from the address.

## What you learn

- How an I2C device answers (ACK).
- Walking through addresses and reporting.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 or later.
2. Connect the USB-C marked **JTAG**.
3. Press **Build and Program** (loads SRAM).

> [!IMPORTANT]
> An HW-61 (LCD) plugged straight in has SDA and SCL swapped: to scan it, set `scl` = 27 and `sda` = 28 in `pins.cst`.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- [`divisor.vhd`](src/divisor.vhd)
- [`escaner.vhd`](src/escaner.vhd)
- [`i2c.vhd`](src/i2c.vhd)
- [`informe.vhd`](src/informe.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)

## State machines

`escaner.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_escaner_estado-oscuro.png">
  <img src="docs/fsm_escaner_estado.png" alt="escaner.estado">
</picture>

[SVG](docs/fsm_escaner_estado.svg)

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `scl` | I2C SCL | 28 |
| `sda` | I2C SDA | 27 |
| `tx` | UART TX (CH340) | 10 |

All signals are 3.3 V.

</details>
