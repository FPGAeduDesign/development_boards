# Kallpax Core-20k

[English](README.md) · [Todas las placas](../README.md)

Placa con FPGA **Gowin GW2AR-18** para proyectos de video, audio, red y sistemas completos. Todo con **software libre** y sin salir de VS Code.

![Partes de la placa](docs/img/mapa.png)

## Empieza en 3 pasos

1. Instala la extensión **[FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign)** 0.26.0 o posterior desde el Marketplace de VS Code y, desde ella, las herramientas.
2. Conecta el USB-C.
3. Abre la carpeta de un ejemplo y pulsa **Build and Program**.

## Ejemplos

27 proyectos en VHDL, en cuatro niveles, cada uno con sus diagramas. 26 están probados en la placa. El 18 (microSD) está comprobado en simulación y falta probarlo con una tarjeta.

<table>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/28_bsram_vs_sdram/README.es.md"><img src="examples/vhdl/28_bsram_vs_sdram/docs/portada.png" alt="BSRAM contra SDRAM"><br><b>BSRAM contra SDRAM</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/17_hdmi_barras/README.es.md"><img src="examples/vhdl/17_hdmi_barras/docs/portada.png" alt="HDMI: barras de color"><br><b>HDMI: barras de color</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/20_ping/README.es.md"><img src="examples/vhdl/20_ping/docs/portada.png" alt="Responder a un ping"><br><b>Responder a un ping</b></a></td>
</tr>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/13_adc_oled/README.es.md"><img src="examples/vhdl/13_adc_oled/docs/portada.png" alt="Voltímetro de 8 canales"><br><b>Voltímetro de 8 canales</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/15_estrellita/README.es.md"><img src="examples/vhdl/15_estrellita/docs/portada.png" alt="Estrellita"><br><b>Estrellita</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/09_semaforo/README.es.md"><img src="examples/vhdl/09_semaforo/docs/portada.png" alt="Semáforo"><br><b>Semáforo</b></a></td>
</tr>
</table>

**[Ver los 27 ejemplos →](examples/README.es.md)** · [Bitstreams listos para cargar](prebuilt/README.es.md)

## Periféricos y pines

| Periférico | Detalle | Pines de la FPGA | Ejemplos |
|---|---|---|---|
| Reloj | 100 MHz | 6 | — |
| 8 LEDs | LD1 a LD8, activos en alto | 9 11 15 24 26 28 30 33 | [01](examples/vhdl/01_interruptores/README.es.md) [02](examples/vhdl/02_compuertas/README.es.md) [03](examples/vhdl/03_binario_oled/README.es.md) [04](examples/vhdl/04_parpadeo/README.es.md) [05](examples/vhdl/05_barrido/README.es.md) [06](examples/vhdl/06_contador/README.es.md) [07](examples/vhdl/07_pulsadores/README.es.md) [08](examples/vhdl/08_pwm/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) [11](examples/vhdl/11_uart_rx/README.es.md) [13](examples/vhdl/13_adc_oled/README.es.md) [14](examples/vhdl/14_tono/README.es.md) [15](examples/vhdl/15_estrellita/README.es.md) [16](examples/vhdl/16_uart_teclas/README.es.md) [18](examples/vhdl/18_microsd/README.es.md) [19](examples/vhdl/19_ethernet/README.es.md) [20](examples/vhdl/20_ping/README.es.md) [21](examples/vhdl/21_sdram/README.es.md) [22](examples/vhdl/22_flash/README.es.md) [29](examples/vhdl/29_vumetro/README.es.md) |
| 8 interruptores | SW1 a SW8, activos en alto | 7 10 12 23 25 27 29 32 | [01](examples/vhdl/01_interruptores/README.es.md) [02](examples/vhdl/02_compuertas/README.es.md) [03](examples/vhdl/03_binario_oled/README.es.md) [06](examples/vhdl/06_contador/README.es.md) [13](examples/vhdl/13_adc_oled/README.es.md) [14](examples/vhdl/14_tono/README.es.md) [25](examples/vhdl/25_ov7670_gris/README.es.md) [26](examples/vhdl/26_ov7670_color/README.es.md) [27](examples/vhdl/27_ov7670_sdram/README.es.md) [28](examples/vhdl/28_bsram_vs_sdram/README.es.md) [29](examples/vhdl/29_vumetro/README.es.md) |
| 3 pulsadores | S1 a S3; S3 se comparte con la microSD | 34 35 38 | [06](examples/vhdl/06_contador/README.es.md) [07](examples/vhdl/07_pulsadores/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) [18](examples/vhdl/18_microsd/README.es.md) [22](examples/vhdl/22_flash/README.es.md) |
| OLED | SSD1306 128×64, I2C (0x3C) | SCL 43 · SDA 44 | [03](examples/vhdl/03_binario_oled/README.es.md) [06](examples/vhdl/06_contador/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) [12](examples/vhdl/12_oled/README.es.md) [13](examples/vhdl/13_adc_oled/README.es.md) [18](examples/vhdl/18_microsd/README.es.md) [19](examples/vhdl/19_ethernet/README.es.md) [20](examples/vhdl/20_ping/README.es.md) [21](examples/vhdl/21_sdram/README.es.md) [22](examples/vhdl/22_flash/README.es.md) |
| UART | segundo puerto serie del USB-C, hasta 1,5 Mbps | TX 4 · RX 3 | [10](examples/vhdl/10_uart_tx/README.es.md) [11](examples/vhdl/11_uart_rx/README.es.md) [15](examples/vhdl/15_estrellita/README.es.md) [16](examples/vhdl/16_uart_teclas/README.es.md) [20](examples/vhdl/20_ping/README.es.md) [21](examples/vhdl/21_sdram/README.es.md) [22](examples/vhdl/22_flash/README.es.md) [29](examples/vhdl/29_vumetro/README.es.md) |
| ADC | MCP3208, 8 canales, 12 bits, 0 a 3,3 V | CS 64 · MOSI 65 · MISO 66 · CLK 67 | [13](examples/vhdl/13_adc_oled/README.es.md) |
| Salida de audio | MAX98357A (I2S), para parlante | BCLK 46 · LRCLK 45 · DIN 47 · SD_MODE 48 | [14](examples/vhdl/14_tono/README.es.md) [15](examples/vhdl/15_estrellita/README.es.md) [16](examples/vhdl/16_uart_teclas/README.es.md) [29](examples/vhdl/29_vumetro/README.es.md) |
| Entrada de audio | PCM1808 (I2S), jack de 3,5 mm | SCKI 51 · BCK 50 · LRCK 52 · DOUT 49 | [29](examples/vhdl/29_vumetro/README.es.md) |
| microSD | SPI | CS 41 · MOSI 40 · CLK 39 · MISO 38 | [18](examples/vhdl/18_microsd/README.es.md) |
| Ethernet | LAN8742A, 10/100 (RMII) | REFCLK 58 · TXEN 57 · TXD 56 54 · RXD 62 63 · CRS_DV 61 · MDC 59 · MDIO 60 | [19](examples/vhdl/19_ethernet/README.es.md) [20](examples/vhdl/20_ping/README.es.md) |
| HDMI | salida, 4 pares diferenciales (P/N) | CK 134/133 · D0 136/135 · D1 138/137 · D2 140/139 | [17](examples/vhdl/17_hdmi_barras/README.es.md) [25](examples/vhdl/25_ov7670_gris/README.es.md) [26](examples/vhdl/26_ov7670_color/README.es.md) [27](examples/vhdl/27_ov7670_sdram/README.es.md) [28](examples/vhdl/28_bsram_vs_sdram/README.es.md) |
| Cámara | DVP, conector plano de 24 pines | D2–D9 121 119 118 120 122 124 125 128 · PCLK 123 · XCLK 126 · HREF 129 · VSYNC 130 · SCL 131 · SDA 132 | [25](examples/vhdl/25_ov7670_gris/README.es.md) [26](examples/vhdl/26_ov7670_color/README.es.md) [27](examples/vhdl/27_ov7670_sdram/README.es.md) [28](examples/vhdl/28_bsram_vs_sdram/README.es.md) |
| SDRAM | 8 MB, dentro del chip | internos | [21](examples/vhdl/21_sdram/README.es.md) [27](examples/vhdl/27_ov7670_sdram/README.es.md) [28](examples/vhdl/28_bsram_vs_sdram/README.es.md) |
| Flash SPI | 8 MB, guarda el diseño | CLK 93 · CS 94 · MOSI 95 · MISO 96 | [22](examples/vhdl/22_flash/README.es.md) |
| GPIO | 32 en un header 2×20 | ver el manual | — |

Todos los pines están en el [archivo de restricciones base](hardware/kallpax_core_20k.cst).

> [!WARNING]
> **S3** comparte pin con la microSD: no lo pulses con una tarjeta puesta. **Los pines no toleran 5 V.**

## Manual de usuario

<a href="docs/Manual_Kallpax_Core-20k_v1.3_es.pdf"><img src="docs/img/manual.png" alt="Páginas del manual"></a>

**[Abrir el manual (PDF, v1.3)](docs/Manual_Kallpax_Core-20k_v1.3_es.pdf)**: esquemáticos y asignación de pines de cada periférico.

## Especificaciones

| Recurso | Valor |
|---|---|
| Lógica | 20 736 LUT4 · 15 552 FF |
| Memoria de bloques | 828 Kbit |
| SDRAM | 8 MB en el mismo chip |
| Multiplicadores 18×18 | 48 |
| PLL | 4 |
| Reloj | 100 MHz |
| Programador | CH32V203 integrado: JTAG y UART por USB-C |

Dispositivo: `GW2AR-LV18EQ144C8/I7`.
