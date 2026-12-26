# 12 · ADC on an OLED

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

Measures the voltage on input **A0** ten times per second and shows it on an OLED screen, with a bar, and on the display (`1.650`). It teaches **I2C**: two wires to talk to several chips.

## What you need

- An **SSD1306 I2C** OLED on the I2C header (GND, VCC to 3V3, SCL, SDA). It is set up for the **128×32** one (0.91"); for the **128×64** one (0.96") change `OLED_FILAS` to `64` in `src/placa.vhd`.
- Something to measure on **A0**: a potentiometer between 3V3 and GND, or a wire to 3V3 or GND. **Do not exceed 3.3 V.**

## Blocks

- `i2c.vhd`: I2C master, used twice.
- `ads1115.vhd`: asks the ADC for a reading.
- `bin_bcd.vhd`: millivolts to digits.
- `oled.vhd` and `pantalla.vhd`: send and draw the image.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`: those of the counter.
- `adc_oled.vhd`: connects the blocks.

Some OLED modules do not answer when the lines are only released to the board's resistors. That is why `i2c.vhd` has the `FUERTE` option, which the OLED uses: it also drives the high level and releases SDA only while the screen answers. The ADC stays open-drain.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `adc_scl` | ADS1115 | 57 | 3.3 V |
| `adc_sda` | ADS1115 | 56 | 3.3 V |
| `oled_scl` | Header I2C SCL | 55 | 3.3 V |
| `oled_sda` | Header I2C SDA | 54 | 3.3 V |
| `seg[0]` | A | 84 | 1.8 V |
| `seg[1]` | B | 82 | 1.8 V |
| `seg[2]` | C | 80 | 1.8 V |
| `seg[3]` | D | 77 | 3.3 V |
| `seg[4]` | E | 76 | 3.3 V |
| `seg[5]` | F | 83 | 1.8 V |
| `seg[6]` | G | 81 | 1.8 V |
| `seg[7]` | dot | 79 | 1.8 V |
| `dig[0]` | DIG1 | 85 | 1.8 V |
| `dig[1]` | DIG2 | 86 | 1.8 V |
| `dig[2]` | DIG3 | 3 | 1.8 V |
| `dig[3]` | DIG4 | 4 | 1.8 V |

## How to use it

1. Connect the OLED and input A0 with the board powered off.
2. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.

## Try it

Change `x"C2"` to `x"D2"` in `ads1115.vhd` to measure **A1**.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`oled.vhd` · `bloque`

[![State machine oled.bloque](docs/fsm_oled_bloque.png)](docs/fsm_oled_bloque.svg)

`oled.vhd` · `estado`

[![State machine oled.estado](docs/fsm_oled_estado.png)](docs/fsm_oled_estado.svg)
