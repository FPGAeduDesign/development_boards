# 12 · ADC on an OLED

[Español](README.es.md) · [← 11](../11_uart_rx/README.md) · [All examples](../../README.md) · [13 →](../13_flash_spi/README.md)

<img src="docs/portada.png" width="600" alt="ADC on the OLED">

**Level 3** · VHDL · uses ADC, OLED and display

Measures the voltage on input **A0** ten times per second and shows it on an OLED screen, with a bar, and on the display (`1.650`). It teaches **I2C**: two wires to talk to several chips.

## What you learn

- The I2C protocol.
- Converting a binary number into decimal digits.

## What you need

- An **SSD1306 I2C** OLED on the I2C header (GND, VCC to 3V3, SCL, SDA). It is set up for the **128×32** one (0.91"); for the **128×64** one (0.96") change `OLED_FILAS` to `64` in `src/placa.vhd`.
- Something to measure on **A0**: a potentiometer between 3V3 and GND, or a wire to 3V3 or GND. **Do not exceed 3.3 V.**

## How to use it

1. Connect the OLED and input A0 with the board powered off.
2. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

- `i2c.vhd`: I2C master, used twice.
- `ads1115.vhd`: asks the ADC for a reading.
- `bin_bcd.vhd`: millivolts to digits.
- `oled.vhd` and `pantalla.vhd`: send and draw the image.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`: those of the counter.
- `adc_oled.vhd`: connects the blocks.

Some OLED modules do not answer when the lines are only released to the board's resistors. That is why `i2c.vhd` has the `FUERTE` option, which the OLED uses: it also drives the high level and releases SDA only while the screen answers. The ADC stays open-drain.

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`oled.vhd` · `bloque`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_bloque-oscuro.png">
  <img src="docs/fsm_oled_bloque.png" alt="State machine oled.bloque">
</picture>

[SVG](docs/fsm_oled_bloque.svg)

`oled.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_estado-oscuro.png">
  <img src="docs/fsm_oled_estado.png" alt="State machine oled.estado">
</picture>

[SVG](docs/fsm_oled_estado.svg)

## Try it

Change `x"C2"` to `x"D2"` in `ads1115.vhd` to measure **A1**.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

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

</details>
