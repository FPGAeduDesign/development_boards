# Explorer Lite-1k · Bitstreams listos

[English](README.md) · [La placa](../README.es.md)

Los 18 [ejemplos](../examples/README.es.md) ya compilados, para probar la placa sin instalar todas las herramientas.

| Archivo | Qué hace | Código |
|---|---|---|
| [`01_interruptores.fs`](01_interruptores.fs) | DIP 1 a 4 encienden LED4 a LED7 | [código](../examples/vhdl/01_interruptores/README.es.md) |
| [`02_compuertas.fs`](02_compuertas.fs) | AND, OR, XOR y NAND de DIP 1 y 2 | [código](../examples/vhdl/02_compuertas/README.es.md) |
| [`03_binario_display.fs`](03_binario_display.fs) | Los DIP se ven de 0 a F | [código](../examples/vhdl/03_binario_display/README.es.md) |
| [`04_parpadeo.fs`](04_parpadeo.fs) | LED4 parpadea | [código](../examples/vhdl/04_parpadeo/README.es.md) |
| [`05_barrido.fs`](05_barrido.fs) | Los 4 LEDs se llenan en los dos sentidos | [código](../examples/vhdl/05_barrido/README.es.md) |
| [`06_contador.fs`](06_contador.fs) | Cuenta 0000–9999; SW1 reinicia, DIP 4 invierte | [código](../examples/vhdl/06_contador/README.es.md) |
| [`07_pulsadores.fs`](07_pulsadores.fs) | SW1 suma, SW2 resta | [código](../examples/vhdl/07_pulsadores/README.es.md) |
| [`08_rgb_pwm.fs`](08_rgb_pwm.fs) | LED RGB: rojo, verde, azul (sin cable UART) | [código](../examples/vhdl/08_rgb_pwm/README.es.md) |
| [`09_semaforo.fs`](09_semaforo.fs) | Semáforo; SW1 es el peatón (sin cable UART) | [código](../examples/vhdl/09_semaforo/README.es.md) |
| [`10_uart_tx.fs`](10_uart_tx.fs) | Envía un saludo a 115200 | [código](../examples/vhdl/10_uart_tx/README.es.md) |
| [`11_uart_rx.fs`](11_uart_rx.fs) | Eco por UART; los números van al display | [código](../examples/vhdl/11_uart_rx/README.es.md) |
| [`12_escaner_i2c.fs`](12_escaner_i2c.fs) | Informa por UART qué hay en el bus I2C | [código](../examples/vhdl/12_escaner_i2c/README.es.md) |
| [`13_oled.fs`](13_oled.fs) | Texto en OLED SSD1306 128×32 | [código](../examples/vhdl/13_oled/README.es.md) |
| [`14_lcd_i2c.fs`](14_lcd_i2c.fs) | Texto en LCD 16×2 (HW-61 en 0x27, enchufado directo) | [código](../examples/vhdl/14_lcd_i2c/README.es.md) |
| [`15_teclado.fs`](15_teclado.fs) | Teclado 4×4 en la fila del LCD (pines 43 a 34) | [código](../examples/vhdl/15_teclado/README.es.md) |
| [`16_oled_sh1106.fs`](16_oled_sh1106.fs) | Texto en OLED de 1,3 pulgadas (SH1106), imagen girada | [código](../examples/vhdl/16_oled_sh1106/README.es.md) |
| [`17_distancia.fs`](17_distancia.fs) | Distancia con HC-SR04 en el display | [código](../examples/vhdl/17_distancia/README.es.md) |
| [`18_distancia_oled.fs`](18_distancia_oled.fs) | Distancia con HC-SR04 en OLED de 1,3 pulgadas | [código](../examples/vhdl/18_distancia_oled/README.es.md) |

## Cómo cargarlos

Conecta el USB-C marcado **JTAG** y, con [openFPGALoader](https://github.com/trabucayre/openFPGALoader):

```bash
openFPGALoader -b tangnano1k 04_parpadeo.fs
```

Se carga en SRAM: se pierde al apagar la placa. El perfil `tangnano1k` sirve porque la placa usa el mismo chip y la misma interfaz de programación.

Para los ejemplos 10 a 12, conecta además el USB-C marcado **UART**. Para el 08 y el 09, desconéctalo: el LED verde comparte pin con el CH340.
