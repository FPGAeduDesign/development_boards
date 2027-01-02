# Explorer Lite-1k

[English](README.md) · [Todas las placas](../README.md)

La placa de entrada de la serie Explorer, con una FPGA **Gowin GW1NZ-1**, para dar los primeros pasos en diseño digital. Todo con **software libre** y sin salir de VS Code.

![Partes de la placa](docs/img/mapa.png)

## Empieza en 3 pasos

1. Instala la extensión **[FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign)** desde el Marketplace de VS Code y, desde ella, las herramientas.
2. Conecta el USB-C marcado **JTAG**.
3. Abre la carpeta de un ejemplo y pulsa **Build and Program**.

## Ejemplos

18 proyectos en VHDL, en tres niveles, probados en la placa, cada uno con su simulación y sus diagramas.

<table>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/14_lcd_i2c/README.es.md"><img src="examples/vhdl/14_lcd_i2c/docs/portada.png" alt="LCD por I2C"><br><b>LCD por I2C</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/13_oled/README.es.md"><img src="examples/vhdl/13_oled/docs/portada.png" alt="Texto en OLED"><br><b>Texto en OLED</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/09_semaforo/README.es.md"><img src="examples/vhdl/09_semaforo/docs/portada.png" alt="Semáforo"><br><b>Semáforo</b></a></td>
</tr>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/06_contador/README.es.md"><img src="examples/vhdl/06_contador/docs/portada.png" alt="Contador"><br><b>Contador</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/08_rgb_pwm/README.es.md"><img src="examples/vhdl/08_rgb_pwm/docs/portada.png" alt="LED RGB"><br><b>LED RGB</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/11_uart_rx/README.es.md"><img src="examples/vhdl/11_uart_rx/docs/portada.png" alt="UART"><br><b>UART</b></a></td>
</tr>
</table>

**[Ver los 18 ejemplos →](examples/README.es.md)** · [Bitstreams listos para cargar](prebuilt/README.es.md)

Los ejemplos en **Verilog** y **SystemVerilog** están en desarrollo.

## Periféricos y pines

| Periférico | Detalle | Pines de la FPGA | Ejemplos |
|---|---|---|---|
| Reloj | 27 MHz | 47 | — |
| 4 LEDs | activos en alto | 24 23 22 21 | [01](examples/vhdl/01_interruptores/README.es.md) [02](examples/vhdl/02_compuertas/README.es.md) [04](examples/vhdl/04_parpadeo/README.es.md) [05](examples/vhdl/05_barrido/README.es.md) |
| 4 interruptores DIP | activos en alto | 20 19 18 17 | [01](examples/vhdl/01_interruptores/README.es.md) [02](examples/vhdl/02_compuertas/README.es.md) [03](examples/vhdl/03_binario_display/README.es.md) [06](examples/vhdl/06_contador/README.es.md) |
| 2 pulsadores | SW1, SW2 | 13 44 | [06](examples/vhdl/06_contador/README.es.md) [07](examples/vhdl/07_pulsadores/README.es.md) [08](examples/vhdl/08_rgb_pwm/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) |
| Display de 4 dígitos | multiplexado | segmentos 34 32 30 29 28 33 31 27 · dígitos 24 23 22 21 | [03](examples/vhdl/03_binario_display/README.es.md) [06](examples/vhdl/06_contador/README.es.md) [07](examples/vhdl/07_pulsadores/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) [11](examples/vhdl/11_uart_rx/README.es.md) [17](examples/vhdl/17_distancia/README.es.md) |
| LED RGB | R, G, B | 9 11 10 | [08](examples/vhdl/08_rgb_pwm/README.es.md) [09](examples/vhdl/09_semaforo/README.es.md) |
| UART | CH340, 115200 | TX 10 · RX 11 | [10](examples/vhdl/10_uart_tx/README.es.md) [11](examples/vhdl/11_uart_rx/README.es.md) [12](examples/vhdl/12_escaner_i2c/README.es.md) |
| I2C | OLED SSD1306, LCD | SCL 28 · SDA 27 | [12](examples/vhdl/12_escaner_i2c/README.es.md) [13](examples/vhdl/13_oled/README.es.md) [14](examples/vhdl/14_lcd_i2c/README.es.md) [16](examples/vhdl/16_oled_sh1106/README.es.md) [18](examples/vhdl/18_distancia_oled/README.es.md) |
| Teclado 4×4 (externo) | en la fila del LCD | filas 43 42 41 40 · columnas 39 38 35 34 | [15](examples/vhdl/15_teclado/README.es.md) |
| Sensor HC-SR04 (externo) | en la fila del LCD | Vcc 40 · Trig 41 · Echo 42 · GND 43 | [17](examples/vhdl/17_distancia/README.es.md) [18](examples/vhdl/18_distancia_oled/README.es.md) |
| LCD paralelo | HD44780 | RS 31 · RW 32 · E 33 · D 34 35 38 39 40 41 42 43 | — |
| PSRAM | 8 MB, opcional | CS 42 · SCK 6 · SIO 40 39 38 41 | — |

> [!WARNING]
> Varios pines se comparten: los LEDs con los dígitos del display; el verde y el azul del LED RGB con la UART; dos segmentos del display con el I2C; y el conector LCD con el display y la PSRAM. **Los pines no toleran 5 V.**

## Manual de usuario

<a href="docs/UserManualExplorerLite1k.pdf"><img src="docs/img/manual.png" alt="Páginas del manual"></a>

**[Abrir el manual (PDF, v1.4)](docs/UserManualExplorerLite1k.pdf)**: esquemáticos, ubicación de cada periférico y asignación de pines.

## Especificaciones

| Recurso | Valor |
|---|---|
| Lógica | 1 152 LUT4 · 864 FF |
| Memoria de bloques | 72 Kbit |
| Flash de usuario | 64 Kbit |
| PLL | 1 |
| Reloj | 27 MHz |
| Programador | BL702 integrado, por USB-C |

Dispositivo: `GW1NZ-LV1QN48C6/I5`.
