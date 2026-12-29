# 14 · 16x2 LCD over I2C

[Español](README.es.md) · [← 13](../13_oled/README.md) · [All examples](../../README.md) · [15 →](../15_teclado/README.md)

<img src="docs/portada.png" width="600" alt="LCD I2C">

VHDL · uses the I2C bus · HD44780 LCD with a PCF8574 backpack (HW-61)

Writes two lines on a 1602 LCD using only two pins. The second one counts seconds.

```
Explorer Lite-1k
Segundos:   0012
```

<img src="docs/foto.jpg" width="600" alt="LCD showing the text">

## Wiring

The backpack plugs **straight** into the I2C header, no wires.

<img src="docs/conexion.jpg" width="420" alt="HW-61 backpack plugged into the I2C header">

| HW-61 backpack | Lands on | FPGA pin |
|---|---|---|
| GND | GND | |
| VCC | 3.3 | |
| SDA | SCL | 28 |
| SCL | SDA | 27 |

The two signals **end up swapped** because the backpack and the board order them differently. No wires needed to fix it: `pins.cst` already maps `sda` to pin 28 and `scl` to pin 27. If you use wires and match the labels, set `scl` = 28 and `sda` = 27.

> [!WARNING]
> The header has two rows with **GND and 3.3 in opposite order**. Use the one matching the backpack's `GND VCC`: reversed, you can burn it. Power it from **3.3 V, not 5 V**, since the FPGA pins are not 5 V tolerant.

**If nothing shows:**

1. Backlight off: check VCC, GND and the `LED` jumper.
2. Backlight on but no characters: turn the blue contrast potentiometer. Some LCDs need 5 V and show no text at 3.3 V.
3. Contrast is fine and still blank: check that `scl` and `sda` in `pins.cst` match how you connected it (plugged in or wired).
4. Run the I2C scanner example (12), using the same `scl` and `sda` pins in its `pins.cst`. The backpack answers at `0x27` (PCF8574) or `0x3F` (PCF8574A). For `0x3F`, change `LCD_DIR` in `src/placa.vhd`.

## How to use it

1. Plug in the LCD with the board powered off.
2. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and click **Build and Program**.

## What you learn

- Driving an HD44780 LCD in 4-bit mode.
- Using an I2C expander as extra outputs: `D7-D4` data, `D3` backlight, `D2` E, `D1` R/W, `D0` RS.

## How it is built

- `i2c.vhd`: I2C master.
- `lcd.vhd`: sets up the display and redraws it continuously.
- `contador.vhd`: seconds in four digits.
- `hola_lcd.vhd`: connects the parts. `placa.vhd`: clock and backpack address.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## Diagrams

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structure">
</picture>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_lcd_estado-oscuro.png">
  <img src="docs/fsm_lcd_estado.png" alt="lcd.estado">
</picture>

## Try it

Change `LINEA1` in `lcd.vhd` to your name (exactly 16 characters).

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

