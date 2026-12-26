# 22 · I2C scanner

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

Asks at every address, from `0x08` to `0x77`, who is connected on the **two I2C buses** of the board, and reports it on the serial port and on the display. It is the first thing to try when a sensor or a screen does not answer.

```
Header OLED (SCL 55, SDA 54)
  0x3C  OLED SSD1306
Bus del ADC (SCL 57, SDA 56)
  0x48  ADC ADS1115
```

On the display, `1. 3C` is address `0x3C` on the OLED header and `2. 48` is `0x48` on the ADC bus. `----` means nothing is there (or it is the first search).

The name is guessed from the address: it is the most likely device, the chip identity is not read.

## How it works

For each address: **start**, send the address, **stop**. If someone pulls SDA low on the ninth pulse (ACK), it is there. Before each search, 9 pulses and a stop release a device that may have been left halfway.

## Blocks

- `i2c.vhd`: I2C master (that of example 12, with the `nack` output).
- `escaner.vhd`: walks the addresses of both buses.
- `informe.vhd` and `transmisor.vhd`: write the text to the serial port.
- `resultados.vhd` and `display.vhd`: keep up to 8 findings and show them.
- `divisor.vhd`, `placa.vhd`: the usual ones.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `oled_scl` | Header I2C SCL | 55 | 3.3 V |
| `oled_sda` | Header I2C SDA | 54 | 3.3 V |
| `adc_scl` | ADS1115 | 57 | 3.3 V |
| `adc_sda` | ADS1115 | 56 | 3.3 V |
| `tx` | UART → PC | 51 | 3.3 V |
| `seg[0..7]` | A–G and dot | 84, 82, 80, 77, 76, 83, 81, 79 | 1.8 / 3.3 V |
| `dig[0..3]` | DIG1–DIG4 | 85, 86, 3, 4 | 1.8 V |

## How to use it

1. Connect the modules with the board powered off (I2C header: GND, 3V3, SCL, SDA).
2. Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.
3. Open a serial monitor at **115200** on the board port, or connect a 3.3 V USB-serial module: its RXD to **pin 51** and GND to GND.

The OLED header is driven with the high level forced, because some screens do not answer with the board resistors alone. Do not connect there devices that stretch the clock.

## Try it

Add the name of your sensor to the `nombre` function in `informe.vhd`.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)

## State machine

Exported from the extension’s FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state.

`escaner.vhd` · `estado`

[![State machine escaner.estado](docs/fsm_escaner_estado.png)](docs/fsm_escaner_estado.svg)
