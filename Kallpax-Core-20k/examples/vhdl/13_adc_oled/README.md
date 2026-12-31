# 13 · 8-channel voltmeter

[Español](README.es.md) · [← 12](../12_oled/README.md) · [All examples](../../README.md) · [14 →](../14_tono/README.md)

<img src="docs/portada.png" width="600" alt="8-channel voltmeter">

**Level 3** · VHDL · uses the MCP3208 ADC, the OLED and the switches

## What you will see on your board

The **OLED** shows the voltage of inputs **A0** to **A7**, one per line, with a bar. Each switch shows or hides one channel: **SW1** is A0 and **SW8** is A7. It measures 10 times per second.

## What you learn

- Reading an analog-to-digital converter over SPI.
- Converting the 12-bit code to millivolts.

## What you need

- A potentiometer or a wire, on the analog input header. Connect its GND to the board.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

> [!WARNING]
> The inputs accept **0 to 3.3 V**. Do not connect 5 V. An unconnected input shows random values.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`bin_bcd.vhd`](src/bin_bcd.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`mcp3208.vhd`](src/mcp3208.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`adc_oled.vhd`](src/adc_oled.vhd).

## State machines

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Show the highest value measured on A0.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `sw[0..7]` | SW1 to SW8 | 7 10 12 23 25 27 29 32 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |
| `adc_sclk` | MCP3208 ADC | 67 |
| `adc_mosi` | MCP3208 ADC | 65 |
| `adc_miso` | MCP3208 ADC | 66 |
| `adc_cs` | MCP3208 ADC | 64 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |

All signals are 3.3 V.

</details>
