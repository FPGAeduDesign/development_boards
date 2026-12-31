# Kallpax Core-20k · Bitstreams listos

[English](README.md) · [La placa](../README.es.md)

Los 27 [ejemplos](../examples/README.es.md) ya compilados, para probar la placa sin instalar todas las herramientas.

| Archivo | Qué hace | Código |
|---|---|---|
| [`01_interruptores.fs`](01_interruptores.fs) | SW1 a SW8 encienden LD1 a LD8 | [código](../examples/vhdl/01_interruptores/README.es.md) |
| [`02_compuertas.fs`](02_compuertas.fs) | Ocho compuertas con SW1 y SW2, una por LED | [código](../examples/vhdl/02_compuertas/README.es.md) |
| [`03_binario_oled.fs`](03_binario_oled.fs) | Los interruptores en binario, hexadecimal y decimal en la OLED | [código](../examples/vhdl/03_binario_oled/README.es.md) |
| [`04_parpadeo.fs`](04_parpadeo.fs) | LD1 parpadea una vez por segundo | [código](../examples/vhdl/04_parpadeo/README.es.md) |
| [`05_barrido.fs`](05_barrido.fs) | Los 8 LEDs se llenan en los dos sentidos | [código](../examples/vhdl/05_barrido/README.es.md) |
| [`06_contador.fs`](06_contador.fs) | Cuenta 0000–9999 en la OLED; SW1 invierte, S3 reinicia | [código](../examples/vhdl/06_contador/README.es.md) |
| [`07_pulsadores.fs`](07_pulsadores.fs) | S1 suma, S2 resta, S3 reinicia; la cuenta en los LEDs | [código](../examples/vhdl/07_pulsadores/README.es.md) |
| [`08_pwm.fs`](08_pwm.fs) | Una ola de brillo recorre los LEDs | [código](../examples/vhdl/08_pwm/README.es.md) |
| [`09_semaforo.fs`](09_semaforo.fs) | Semáforo en LEDs y OLED; S1 es el peatón | [código](../examples/vhdl/09_semaforo/README.es.md) |
| [`10_uart_tx.fs`](10_uart_tx.fs) | Envía un saludo por segundo a 115200 | [código](../examples/vhdl/10_uart_tx/README.es.md) |
| [`11_uart_rx.fs`](11_uart_rx.fs) | Eco por UART; el código ASCII en los LEDs | [código](../examples/vhdl/11_uart_rx/README.es.md) |
| [`12_oled.fs`](12_oled.fs) | Texto en la OLED de la placa | [código](../examples/vhdl/12_oled/README.es.md) |
| [`13_adc_oled.fs`](13_adc_oled.fs) | Voltímetro de 8 canales en la OLED; SW1 a SW8 los eligen | [código](../examples/vhdl/13_adc_oled/README.es.md) |
| [`14_tono.fs`](14_tono.fs) | SW1 a SW8 son notas en el parlante | [código](../examples/vhdl/14_tono/README.es.md) |
| [`15_estrellita.fs`](15_estrellita.fs) | Toca «Estrellita» en el parlante y la envía a la PC | [código](../examples/vhdl/15_estrellita/README.es.md) |
| [`16_uart_teclas.fs`](16_uart_teclas.fs) | Las teclas 1 a 8 de la PC tocan notas | [código](../examples/vhdl/16_uart_teclas/README.es.md) |
| [`17_hdmi_barras.fs`](17_hdmi_barras.fs) | Ocho barras de color por HDMI | [código](../examples/vhdl/17_hdmi_barras/README.es.md) |
| [`18_microsd.fs`](18_microsd.fs) | Lee el sector 0 de una microSD y lo resume en la OLED | [código](../examples/vhdl/18_microsd/README.es.md) |
| [`19_ethernet.fs`](19_ethernet.fs) | Identifica el chip de red y muestra si hay enlace | [código](../examples/vhdl/19_ethernet/README.es.md) |
| [`20_ping.fs`](20_ping.fs) | Responde al ping en 192.168.100.50 | [código](../examples/vhdl/20_ping/README.es.md) |
| [`21_sdram.fs`](21_sdram.fs) | Prueba los 8 MB de SDRAM sin parar | [código](../examples/vhdl/21_sdram/README.es.md) |
| [`22_flash.fs`](22_flash.fs) | Identifica la Flash y muestra sus primeros bytes | [código](../examples/vhdl/22_flash/README.es.md) |
| [`25_ov7670_gris.fs`](25_ov7670_gris.fs) | Cámara OV7670 en grises por HDMI; SW2 filtra el ruido | [código](../examples/vhdl/25_ov7670_gris/README.es.md) |
| [`26_ov7670_color.fs`](26_ov7670_color.fs) | Cámara OV7670 a color por HDMI; SW1 grises, SW2 filtro | [código](../examples/vhdl/26_ov7670_color/README.es.md) |
| [`27_ov7670_sdram.fs`](27_ov7670_sdram.fs) | Cámara OV7670 a 640×480 con la SDRAM; SW3 congela | [código](../examples/vhdl/27_ov7670_sdram/README.es.md) |
| [`28_bsram_vs_sdram.fs`](28_bsram_vs_sdram.fs) | Pantalla partida: BSRAM a la izquierda, SDRAM a la derecha | [código](../examples/vhdl/28_bsram_vs_sdram/README.es.md) |
| [`29_vumetro.fs`](29_vumetro.fs) | La música del jack en los LEDs, el parlante y la PC | [código](../examples/vhdl/29_vumetro/README.es.md) |

## Cómo cargarlos

Conecta el USB-C y, con [openFPGALoader](https://github.com/trabucayre/openFPGALoader):

```bash
openFPGALoader -c ft2232 04_parpadeo.fs
```

Se carga en la SRAM: al apagar la placa vuelve el diseño que tenía en la Flash.

26 están probados en la placa. El 18 (microSD) está comprobado en simulación y falta probarlo con una tarjeta.
