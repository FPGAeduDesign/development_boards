# 21 · SDRAM test

[Español](README.es.md) · [← 20](../20_ping/README.md) · [All examples](../../README.md) · [22 →](../22_flash/README.md)

<img src="docs/portada.png" width="600" alt="SDRAM test">

**Level 3** · VHDL · uses the internal SDRAM, the OLED, the UART and the LEDs

## What you will see on your board

It writes the **8 MB**, waits, reads them back and compares, forever. The **OLED** shows (in Spanish) the phase, the passes and the errors: with a healthy memory it says `TODO BIEN` (“all good”). **LD1** to **LD7** count the passes; **LD8** lights if there was any error.

## What you learn

- Driving an SDRAM: rows, columns and refresh.
- Testing a whole memory.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).
4. Optional: over the UART (115200 baud), the `e` key causes an error, to see that it is detected.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2c.vhd`](src/i2c.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`probador.vhd`](src/probador.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`sdram_prueba.vhd`](src/sdram_prueba.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`sdram.vhd`](src/sdram.vhd).

## State machines

`probador.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_probador_estado-oscuro.png">
  <img src="docs/fsm_probador_estado.png" alt="State machine probador.estado">
</picture>

[SVG](docs/fsm_probador_estado.svg)

`sdram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sdram_estado-oscuro.png">
  <img src="docs/fsm_sdram_estado.png" alt="State machine sdram.estado">
</picture>

[SVG](docs/fsm_sdram_estado.svg)

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Measure how long one pass takes.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `rx` | UART, from the PC | 3 |
| `tx` | UART, to the PC | 4 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
