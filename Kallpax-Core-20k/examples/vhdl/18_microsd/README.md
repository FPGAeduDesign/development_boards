# 18 · microSD card

[Español](README.es.md) · [← 17](../17_hdmi_barras/README.md) · [All examples](../../README.md) · [19 →](../19_ethernet/README.md)

<img src="docs/portada.png" width="600" alt="microSD card">

**Level 3** · VHDL · uses the microSD, the OLED, S1 and the LEDs

## What you will see on your board

The board starts the card and reads its **sector 0**. The OLED shows (in Spanish) whether it was read, its type and three values: the partition, where it starts and the signature, which must be `55AA`. **LD1**: read; **LD8**: error. **S1** reads again. **Read only**: nothing on the card changes.

> [!NOTE]
> Checked in simulation. Still to be tried on the board with a card.

## What you learn

- Starting a card in SPI mode.
- Reading a 512-byte block.

## What you need

- A microSD card, formatted on the PC.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

> [!WARNING]
> **S3** shares its pin with the card. Do not press it with the card inserted.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2c.vhd`](src/i2c.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`sd.vhd`](src/sd.vhd) · [`spi.vhd`](src/spi.vhd) · [`microsd.vhd`](src/microsd.vhd).

## State machines

`sd.vhd` · `fase`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sd_fase-oscuro.png">
  <img src="docs/fsm_sd_fase.png" alt="State machine sd.fase">
</picture>

[SVG](docs/fsm_sd_fase.svg)

`sd.vhd` · `paso`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sd_paso-oscuro.png">
  <img src="docs/fsm_sd_paso.png" alt="State machine sd.paso">
</picture>

[SVG](docs/fsm_sd_paso.svg)

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Read the sector where the partition starts.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `s1` | S1 | 34 |
| `sd_cs` | microSD | 41 |
| `sd_mosi` | microSD | 40 |
| `sd_clk` | microSD | 39 |
| `sd_miso` | microSD | 38 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
