# Explorer Edge-9k

[English](README.md) · [Todas las placas](../README.md)

Placa para aprender diseño digital con una FPGA **Gowin GW1NR-9**: desde encender un LED hasta mostrar en un monitor la imagen de una cámara. Todo con **software libre** y sin salir de VS Code.

![Partes de la placa](docs/img/mapa.png)

## Empieza en 3 pasos

1. Instala la extensión **[FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign)** desde el Marketplace de VS Code y, desde ella, las herramientas.
2. Conecta la placa por USB-C.
3. Abre la carpeta de un ejemplo y pulsa **Build and Program**.

## Ejemplos

21 proyectos en VHDL, en cuatro niveles, cada uno con su simulación y sus diagramas.

<table>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/14_hdmi_barras/README.es.md"><img src="examples/vhdl/14_hdmi_barras/docs/portada.png" alt="Barras HDMI"><br><b>Barras HDMI</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/20_camara_720p/README.es.md"><img src="examples/vhdl/20_camara_720p/docs/portada.png" alt="Cámara a 720p"><br><b>Cámara a 720p</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/19_microsd/README.es.md"><img src="examples/vhdl/19_microsd/docs/portada.png" alt="Tarjeta microSD"><br><b>Tarjeta microSD</b></a></td>
</tr>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/09_semaforo/README.es.md"><img src="examples/vhdl/09_semaforo/docs/portada.png" alt="Semáforo"><br><b>Semáforo</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/12_adc_oled/README.es.md"><img src="examples/vhdl/12_adc_oled/docs/portada.png" alt="ADC en OLED"><br><b>ADC en OLED</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/06_contador/README.es.md"><img src="examples/vhdl/06_contador/docs/portada.png" alt="Contador"><br><b>Contador</b></a></td>
</tr>
</table>

**[Ver los 23 ejemplos →](examples/README.es.md)** · [Bitstreams listos para cargar](prebuilt/README.es.md)

Los ejemplos en **Verilog** y **SystemVerilog** están en desarrollo.

## Periféricos y pines

| Periférico | Detalle | Pines de la FPGA | Ejemplos |
|---|---|---|---|
| Reloj | 27 MHz | 52 | — |
| 8 LEDs | activos en alto | 47 53 49 48 50 51 54 55 | [01](examples/vhdl/01_interruptores/README.es.md) [02](examples/vhdl/02_compuertas/README.es.md) [04](examples/vhdl/04_parpadeo/README.es.md) [05](examples/vhdl/05_barrido/README.es.md) [16](examples/vhdl/16_psram/README.es.md) |
| 4 interruptores DIP | activos en alto | 11 13 14 15 | [01](examples/vhdl/01_interruptores/README.es.md) [02](examples/vhdl/02_compuertas/README.es.md) [03](examples/vhdl/03_binario_display/README.es.md) [06](examples/vhdl/06_contador/README.es.md) [13](examples/vhdl/13_flash_spi/README.es.md) [15](examples/vhdl/15_camara_hdmi/README.es.md) [16](examples/vhdl/16_psram/README.es.md) [17](examples/vhdl/17_camara_psram/README.es.md) [18](examples/vhdl/18_bsram_vs_psram/README.es.md) [19](examples/vhdl/19_microsd/README.es.md) [20](examples/vhdl/20_camara_720p/README.es.md) [23](examples/vhdl/23_ov7670_color/README.es.md) [24](examples/vhdl/24_ov7670_vga/README.es.md) |
| 2 pulsadores | SW1, SW2 | 49 48 | [06](examples/vhdl/06_contador/README.es.md) [07](examples/vhdl/07_pulsadores/README.es.md) [08](examples/vhdl/08_rgb_pwm/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) [19](examples/vhdl/19_microsd/README.es.md) |
| Display de 4 dígitos | multiplexado | segmentos 84 82 80 77 76 83 81 79 · dígitos 85 86 3 4 | [03](examples/vhdl/03_binario_display/README.es.md) [06](examples/vhdl/06_contador/README.es.md) [07](examples/vhdl/07_pulsadores/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) [11](examples/vhdl/11_uart_rx/README.es.md) [12](examples/vhdl/12_adc_oled/README.es.md) [13](examples/vhdl/13_flash_spi/README.es.md) [16](examples/vhdl/16_psram/README.es.md) [19](examples/vhdl/19_microsd/README.es.md) [22](examples/vhdl/22_escaner_i2c/README.es.md) |
| LED RGB | R, G, B | 16 18 17 | [08](examples/vhdl/08_rgb_pwm/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) |
| UART | 115200 | TX 51 · RX 50 | [10](examples/vhdl/10_uart_tx/README.es.md) [11](examples/vhdl/11_uart_rx/README.es.md) |
| OLED I2C | SSD1306 | SCL 55 · SDA 54 | [12](examples/vhdl/12_adc_oled/README.es.md) [22](examples/vhdl/22_escaner_i2c/README.es.md) |
| ADC | ADS1115, 4 canales | SCL 57 · SDA 56 | [12](examples/vhdl/12_adc_oled/README.es.md) [22](examples/vhdl/22_escaner_i2c/README.es.md) |
| Flash SPI | 4 MB | CS 60 · MOSI 61 · MISO 62 · CLK 59 | [13](examples/vhdl/13_flash_spi/README.es.md) |
| PSRAM | dentro de la FPGA | — | [16](examples/vhdl/16_psram/README.es.md) [17](examples/vhdl/17_camara_psram/README.es.md) [18](examples/vhdl/18_bsram_vs_psram/README.es.md) [20](examples/vhdl/20_camara_720p/README.es.md) [23](examples/vhdl/23_ov7670_color/README.es.md) [24](examples/vhdl/24_ov7670_vga/README.es.md) |
| microSD | modo SPI | CS 42 · MOSI 41 · CLK 40 · MISO 39 | [19](examples/vhdl/19_microsd/README.es.md) |
| HDMI | salida | 69/68 71/70 73/72 75/74 | [14](examples/vhdl/14_hdmi_barras/README.es.md) [15](examples/vhdl/15_camara_hdmi/README.es.md) [17](examples/vhdl/17_camara_psram/README.es.md) [18](examples/vhdl/18_bsram_vs_psram/README.es.md) [20](examples/vhdl/20_camara_720p/README.es.md) [23](examples/vhdl/23_ov7670_color/README.es.md) [24](examples/vhdl/24_ov7670_vga/README.es.md) |
| Cámara | OV2640 / OV7670 (DVP) | 19 a 38 | [15](examples/vhdl/15_camara_hdmi/README.es.md) [17](examples/vhdl/17_camara_psram/README.es.md) [18](examples/vhdl/18_bsram_vs_psram/README.es.md) [20](examples/vhdl/20_camara_720p/README.es.md) [23](examples/vhdl/23_ov7670_color/README.es.md) [24](examples/vhdl/24_ov7670_vga/README.es.md) |

> [!WARNING]
> **V1.0.** Algunos pines se comparten. No presiones SW1 ni SW2 si tu diseño maneja LD3 o LD4 como salida. LD5 y LD6 comparten la UART; LD7 y LD8, el I2C de la OLED. El programador de la placa lleva datos de la FPGA a la PC, pero no de vuelta: para recibir hace falta un módulo USB-serie de 3,3 V.

## Manual de usuario

<a href="docs/Manual_Explorer_Edge-9k_v1.4_es.pdf"><img src="docs/img/manual.png" alt="Páginas del manual"></a>

**[Abrir el manual (PDF, v1.4)](docs/Manual_Explorer_Edge-9k_v1.4_es.pdf)**: esquemáticos, ubicación de cada periférico y asignación de pines.

## Especificaciones

| Recurso | Valor |
|---|---|
| Lógica | 8 640 LUT4 · 6 480 FF |
| Memoria de bloques | 468 Kbit |
| PSRAM | 64 Mbit en el mismo chip |
| Multiplicadores 18×18 | 20 |
| PLL | 2 |
| Programador | BL702 integrado, por USB-C |

Dispositivo: `GW1NR-LV9QN88PC6/I5`.
