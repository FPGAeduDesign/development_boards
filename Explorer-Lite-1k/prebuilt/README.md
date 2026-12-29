# Explorer Lite-1k · Prebuilt bitstreams

[Español](README.es.md) · [Board](../README.md)

The 18 [examples](../examples/README.md) already built, to try the board without installing the whole toolchain.

| File | What it does | Source |
|---|---|---|
| [`01_interruptores.fs`](01_interruptores.fs) | DIP 1 to 4 light LED4 to LED7 | [code](../examples/vhdl/01_interruptores/README.md) |
| [`02_compuertas.fs`](02_compuertas.fs) | AND, OR, XOR and NAND of DIP 1 and 2 | [code](../examples/vhdl/02_compuertas/README.md) |
| [`03_binario_display.fs`](03_binario_display.fs) | The DIPs shown as 0 to F | [code](../examples/vhdl/03_binario_display/README.md) |
| [`04_parpadeo.fs`](04_parpadeo.fs) | LED4 blinks | [code](../examples/vhdl/04_parpadeo/README.md) |
| [`05_barrido.fs`](05_barrido.fs) | The 4 LEDs fill both ways | [code](../examples/vhdl/05_barrido/README.md) |
| [`06_contador.fs`](06_contador.fs) | Counts 0000–9999; SW1 resets, DIP 4 reverses | [code](../examples/vhdl/06_contador/README.md) |
| [`07_pulsadores.fs`](07_pulsadores.fs) | SW1 adds, SW2 subtracts | [code](../examples/vhdl/07_pulsadores/README.md) |
| [`08_rgb_pwm.fs`](08_rgb_pwm.fs) | RGB LED: red, green, blue (UART cable out) | [code](../examples/vhdl/08_rgb_pwm/README.md) |
| [`09_semaforo.fs`](09_semaforo.fs) | Traffic light; SW1 is the pedestrian (UART cable out) | [code](../examples/vhdl/09_semaforo/README.md) |
| [`10_uart_tx.fs`](10_uart_tx.fs) | Sends a greeting at 115200 | [code](../examples/vhdl/10_uart_tx/README.md) |
| [`11_uart_rx.fs`](11_uart_rx.fs) | UART echo; digits go to the display | [code](../examples/vhdl/11_uart_rx/README.md) |
| [`12_escaner_i2c.fs`](12_escaner_i2c.fs) | Reports what is on the I2C bus over UART | [code](../examples/vhdl/12_escaner_i2c/README.md) |
| [`13_oled.fs`](13_oled.fs) | Text on a 128×32 SSD1306 OLED | [code](../examples/vhdl/13_oled/README.md) |
| [`14_lcd_i2c.fs`](14_lcd_i2c.fs) | Text on a 16×2 LCD (HW-61 at 0x27, plugged in) | [code](../examples/vhdl/14_lcd_i2c/README.md) |
| [`15_teclado.fs`](15_teclado.fs) | 4×4 keypad on the LCD header (pins 43 to 34) | [code](../examples/vhdl/15_teclado/README.md) |
| [`16_oled_sh1106.fs`](16_oled_sh1106.fs) | Text on a 1.3 inch OLED (SH1106), rotated image | [code](../examples/vhdl/16_oled_sh1106/README.md) |
| [`17_distancia.fs`](17_distancia.fs) | HC-SR04 distance on the display | [code](../examples/vhdl/17_distancia/README.md) |
| [`18_distancia_oled.fs`](18_distancia_oled.fs) | HC-SR04 distance on a 1.3 inch OLED | [code](../examples/vhdl/18_distancia_oled/README.md) |

## How to load them

Connect the USB-C marked **JTAG** and, with [openFPGALoader](https://github.com/trabucayre/openFPGALoader):

```bash
openFPGALoader -b tangnano1k 04_parpadeo.fs
```

This loads SRAM: it is lost when the board is powered off. The `tangnano1k` profile works because this board uses the same chip and programmer interface.

For 10 to 12, also connect the USB-C marked **UART**. For 08 and 09, unplug it: the green LED shares a pin with the CH340.
