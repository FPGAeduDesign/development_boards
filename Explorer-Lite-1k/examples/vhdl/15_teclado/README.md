# 15 · 4×4 keypad

[Español](README.es.md) · [← 14](../14_lcd_i2c/README.md) · [All examples](../../README.md) · [16 →](../16_oled_sh1106/README.md)

<img src="docs/portada.png" width="600" alt="4×4 keypad">

**Level 3** · VHDL · uses a 4×4 matrix keypad, the display and the UART

## What you will see on your board

Each key enters the display from the right and pushes the previous ones; `*` clears and `#` shows as `H`. The key is also sent over the serial port (115200, **UART** USB-C).

## Connecting the keypad

The ribbon plugs **straight into the LCD header**, first pin on **43** and last on **34**: rows on 43, 42, 41, 40 and columns on 39, 38, 35, 34.

> [!WARNING]
> Plug it in with the board powered off and check that no pin touches the `V0`, `5V` or `GND` holes of the same header.

## What you learn

- Scanning a matrix keypad: 16 keys with 8 pins.
- **Positive logic:** one row high and columns with pull-down.
- Debouncing the whole keypad.
- Sharing one pin between two uses at different times.

## Two details of this board

- Rows are outputs that always drive high or low. Pins 43 and 42 (`MODE0`, `MODE1`) stay low when released with `Z`, at least with the open-source tools used here.
- Pin 34 is both column 4 and segment A. While the display is shown, the rows copy that segment so a held key does not dim it.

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

- [`envio.vhd`](src/envio.vhd)
- [`letra_ascii.vhd`](src/letra_ascii.vhd)
- [`matriz.vhd`](src/matriz.vhd)
- [`pantalla.vhd`](src/pantalla.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`teclado.vhd`](src/teclado.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)

## Try it

Make the `A` key show the sum of the digits typed.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `fila[0]` | Keypad row 1 | 43 |
| `fila[1]` | Keypad row 2 | 42 |
| `fila[2]` | Keypad row 3 | 41 |
| `fila[3]` | Keypad row 4 | 40 |
| `col[0]` | Keypad column 1 | 39 |
| `col[1]` | Keypad column 2 | 38 |
| `col[2]` | Keypad column 3 | 35 |
| `col4` | Column 4 and segment A | 34 |
| `seg[0]` | B | 32 |
| `seg[1]` | C | 30 |
| `seg[2]` | D | 29 |
| `seg[3]` | E | 28 |
| `seg[4]` | F | 33 |
| `seg[5]` | G | 31 |
| `seg[6]` | dot | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |
| `tx` | UART TX (CH340) | 10 |

All signals are 3.3 V.

</details>
