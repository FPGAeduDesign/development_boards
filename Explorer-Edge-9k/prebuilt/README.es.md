# Explorer Edge-9k · Bitstreams listos

[English](README.md) · [La placa](../README.es.md)

Los 21 [ejemplos](../examples/README.es.md) ya compilados, para probar la placa sin instalar todas las herramientas.

**[Descargar los 21 bitstreams (.zip)](https://github.com/FPGAeduDesign/development_boards/releases/download/bitstreams/Explorer-Edge-9k-bitstreams.zip)**

| Archivo | Ejemplo | Código |
|---|---|---|
| `01_interruptores.fs` | Interruptores → LEDs · Entradas y salidas | [código](../examples/vhdl/01_interruptores/README.es.md) |
| `02_compuertas.fs` | Compuertas lógicas · AND, OR, XOR y sus negadas | [código](../examples/vhdl/02_compuertas/README.es.md) |
| `03_binario_display.fs` | Binario a display · Decodificador de 7 segmentos | [código](../examples/vhdl/03_binario_display/README.es.md) |
| `04_parpadeo.fs` | Parpadeo de un LED · Dividir el reloj | [código](../examples/vhdl/04_parpadeo/README.es.md) |
| `05_barrido.fs` | Barrido de 8 LEDs · Registro de desplazamiento | [código](../examples/vhdl/05_barrido/README.es.md) |
| `06_contador.fs` | Contador en el display · BCD y multiplexado | [código](../examples/vhdl/06_contador/README.es.md) |
| `07_pulsadores.fs` | Contador manual · Antirrebote de botones | [código](../examples/vhdl/07_pulsadores/README.es.md) |
| `08_rgb_pwm.fs` | LED RGB con PWM · Brillo y mezcla de color | [código](../examples/vhdl/08_rgb_pwm/README.es.md) |
| `09_semaforo.fs` | Semáforo · Máquina de estados | [código](../examples/vhdl/09_semaforo/README.es.md) |
| `10_uart_tx.fs` | UART: transmitir · De la FPGA a la PC | [código](../examples/vhdl/10_uart_tx/README.es.md) |
| `11_uart_rx.fs` | UART: recibir · De la PC a la FPGA | [código](../examples/vhdl/11_uart_rx/README.es.md) |
| `12_adc_oled.fs` | ADC en OLED · Leer un voltaje | [código](../examples/vhdl/12_adc_oled/README.es.md) |
| `13_flash_spi.fs` | Flash SPI · Protocolo SPI | [código](../examples/vhdl/13_flash_spi/README.es.md) |
| `14_hdmi_barras.fs` | HDMI: barras de color · Generar video | [código](../examples/vhdl/14_hdmi_barras/README.es.md) |
| `15_camara_hdmi.fs` | Cámara en el monitor · Capturar una OV2640 | [código](../examples/vhdl/15_camara_hdmi/README.es.md) |
| `16_psram.fs` | Prueba de la PSRAM · 8 MB de memoria interna | [código](../examples/vhdl/16_psram/README.es.md) |
| `17_camara_psram.fs` | Cámara sin tearing · Triple memoria de cuadro | [código](../examples/vhdl/17_camara_psram/README.es.md) |
| `18_bsram_vs_psram.fs` | BSRAM contra PSRAM · Comparar memorias | [código](../examples/vhdl/18_bsram_vs_psram/README.es.md) |
| `19_microsd.fs` | Tarjeta microSD · Leer un sector | [código](../examples/vhdl/19_microsd/README.es.md) |
| `20_camara_720p.fs` | Cámara a 720p · Video en alta resolución | [código](../examples/vhdl/20_camara_720p/README.es.md) |
| `22_escaner_i2c.fs` | Escáner I2C · Encontrar dispositivos | [código](../examples/vhdl/22_escaner_i2c/README.es.md) |

## Cómo cargarlos

Descomprime el archivo, conecta el USB-C y, con [openFPGALoader](https://github.com/trabucayre/openFPGALoader):

```bash
openFPGALoader -b tangnano9k 04_parpadeo.fs
```

Se carga en la SRAM: al apagar la placa vuelve el diseño que tenía en la Flash.
