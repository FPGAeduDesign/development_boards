# Explorer Edge-9k · Ready-to-load bitstreams

[Español](README.es.md) · [The board](../README.md)

The 21 [examples](../examples/README.md) already built, to try the board without installing every tool.

**[Download all 21 bitstreams (.zip)](https://github.com/FPGAeduDesign/development_boards/releases/download/bitstreams/Explorer-Edge-9k-bitstreams.zip)**

| File | Example | Code |
|---|---|---|
| `01_interruptores.fs` | Switches → LEDs · Inputs and outputs | [code](../examples/vhdl/01_interruptores/README.md) |
| `02_compuertas.fs` | Logic gates · AND, OR, XOR and their inverses | [code](../examples/vhdl/02_compuertas/README.md) |
| `03_binario_display.fs` | Binary to display · 7-segment decoder | [code](../examples/vhdl/03_binario_display/README.md) |
| `04_parpadeo.fs` | Blinking an LED · Dividing the clock | [code](../examples/vhdl/04_parpadeo/README.md) |
| `05_barrido.fs` | 8-LED sweep · Shift register | [code](../examples/vhdl/05_barrido/README.md) |
| `06_contador.fs` | Counter on the display · BCD and multiplexing | [code](../examples/vhdl/06_contador/README.md) |
| `07_pulsadores.fs` | Manual counter · Button debouncing | [code](../examples/vhdl/07_pulsadores/README.md) |
| `08_rgb_pwm.fs` | RGB LED with PWM · Brightness and color mixing | [code](../examples/vhdl/08_rgb_pwm/README.md) |
| `09_semaforo.fs` | Traffic light · State machine | [code](../examples/vhdl/09_semaforo/README.md) |
| `10_uart_tx.fs` | UART: transmit · From the FPGA to the PC | [code](../examples/vhdl/10_uart_tx/README.md) |
| `11_uart_rx.fs` | UART: receive · From the PC to the FPGA | [code](../examples/vhdl/11_uart_rx/README.md) |
| `12_adc_oled.fs` | ADC on the OLED · Reading a voltage | [code](../examples/vhdl/12_adc_oled/README.md) |
| `13_flash_spi.fs` | SPI flash · The SPI protocol | [code](../examples/vhdl/13_flash_spi/README.md) |
| `14_hdmi_barras.fs` | HDMI: color bars · Generating video | [code](../examples/vhdl/14_hdmi_barras/README.md) |
| `15_camara_hdmi.fs` | Camera on the monitor · Capturing an OV2640 | [code](../examples/vhdl/15_camara_hdmi/README.md) |
| `16_psram.fs` | PSRAM test · 8 MB of on-chip memory | [code](../examples/vhdl/16_psram/README.md) |
| `17_camara_psram.fs` | Camera without tearing · Triple frame buffer | [code](../examples/vhdl/17_camara_psram/README.md) |
| `18_bsram_vs_psram.fs` | BSRAM vs PSRAM · Comparing memories | [code](../examples/vhdl/18_bsram_vs_psram/README.md) |
| `19_microsd.fs` | microSD card · Reading a sector | [code](../examples/vhdl/19_microsd/README.md) |
| `20_camara_720p.fs` | 720p camera · High-resolution video | [code](../examples/vhdl/20_camara_720p/README.md) |
| `22_escaner_i2c.fs` | I2C scanner · Finding devices | [code](../examples/vhdl/22_escaner_i2c/README.md) |

## How to load them

Unzip the file, connect the USB-C cable and, with [openFPGALoader](https://github.com/trabucayre/openFPGALoader):

```bash
openFPGALoader -b tangnano9k 04_parpadeo.fs
```

It loads to SRAM: after a power cycle the design stored in flash comes back.
