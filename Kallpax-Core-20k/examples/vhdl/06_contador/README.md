# 06 · Counter on the OLED

[Español](README.es.md) · [← 05](../05_barrido/README.md) · [All examples](../../README.md) · [07 →](../07_pulsadores/README.md)

<img src="docs/portada.png" width="600" alt="Counter on the OLED">

**Level 2** · VHDL · uses the OLED, the LEDs, SW1 and S3

## What you will see on your board

Counts from **0000 to 9999**, ten times per second. **SW1** selects: down counts up, up counts down. **S3** resets it. The LEDs show the last two digits in BCD.

## What you learn

- Chaining four decimal digits with carry.
- Repeating a block with `for … generate`.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

> [!WARNING]
> **S3** shares its pin with the microSD. Remove the card before using it.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`bcd.vhd`](src/bcd.vhd) · [`divisor.vhd`](src/divisor.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`letras.vhd`](src/letras.vhd) · [`oled.vhd`](src/oled.vhd) · [`placa.vhd`](src/placa.vhd) · [`textos.vhd`](src/textos.vhd) · [`contador.vhd`](src/contador.vhd).

## State machines

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Add a fifth digit.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `rst` | S3 | 38 |
| `sw` | SW1 | 7 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
