# Kallpax Core-20k · Ejemplos

[English](README.md) · [La placa](../README.es.md)

**27 proyectos en VHDL**, de la primera compuerta a una cámara a 640×480. Se compilan y cargan con herramientas libres desde VS Code.

Instala la extensión [FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign) (0.26.0 o posterior), abre la carpeta de un ejemplo y pulsa **Build and Program**.

26 están probados en la placa. El 18 (microSD) está comprobado en simulación y falta probarlo con una tarjeta.

## Descargar solo estos ejemplos

Sin bajar todo el repositorio (unos 15 MB). Necesitas [Git](https://git-scm.com/downloads); los comandos son los mismos en Linux y en Windows:

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/FPGAeduDesign/development_boards.git ejemplos-kallpax-20k
cd ejemplos-kallpax-20k
git sparse-checkout set Kallpax-Core-20k/examples
```

Los ejemplos quedan en `ejemplos-kallpax-20k/Kallpax-Core-20k/examples/vhdl`. Para actualizarlos después, usa `git pull` en esa carpeta.

## Nivel 1 · Lógica y primeros tiempos

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/01_interruptores/README.es.md"><img src="vhdl/01_interruptores/docs/portada.png" alt="Interruptores → LEDs"></a><br><b><a href="vhdl/01_interruptores/README.es.md">01 · Interruptores → LEDs</a></b><br><sub>Entradas y salidas</sub></td>
<td width="33%" valign="top"><a href="vhdl/02_compuertas/README.es.md"><img src="vhdl/02_compuertas/docs/portada.png" alt="Compuertas lógicas"></a><br><b><a href="vhdl/02_compuertas/README.es.md">02 · Compuertas lógicas</a></b><br><sub>AND, OR, XOR y sus negadas</sub></td>
<td width="33%" valign="top"><a href="vhdl/03_binario_oled/README.es.md"><img src="vhdl/03_binario_oled/docs/portada.png" alt="Binario en la OLED"></a><br><b><a href="vhdl/03_binario_oled/README.es.md">03 · Binario en la OLED</a></b><br><sub>Binario, hexadecimal y decimal</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/04_parpadeo/README.es.md"><img src="vhdl/04_parpadeo/docs/portada.png" alt="Parpadeo de un LED"></a><br><b><a href="vhdl/04_parpadeo/README.es.md">04 · Parpadeo de un LED</a></b><br><sub>Dividir el reloj</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Nivel 2 · Circuitos secuenciales

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/05_barrido/README.es.md"><img src="vhdl/05_barrido/docs/portada.png" alt="Barrido de 8 LEDs"></a><br><b><a href="vhdl/05_barrido/README.es.md">05 · Barrido de 8 LEDs</a></b><br><sub>Registro de desplazamiento</sub></td>
<td width="33%" valign="top"><a href="vhdl/06_contador/README.es.md"><img src="vhdl/06_contador/docs/portada.png" alt="Contador en la OLED"></a><br><b><a href="vhdl/06_contador/README.es.md">06 · Contador en la OLED</a></b><br><sub>Cifras decimales (BCD)</sub></td>
<td width="33%" valign="top"><a href="vhdl/07_pulsadores/README.es.md"><img src="vhdl/07_pulsadores/docs/portada.png" alt="Contador manual"></a><br><b><a href="vhdl/07_pulsadores/README.es.md">07 · Contador manual</a></b><br><sub>Antirrebote de botones</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/08_pwm/README.es.md"><img src="vhdl/08_pwm/docs/portada.png" alt="Ola de brillo con PWM"></a><br><b><a href="vhdl/08_pwm/README.es.md">08 · Ola de brillo con PWM</a></b><br><sub>Brillo variable en 8 LEDs</sub></td>
<td width="33%" valign="top"><a href="vhdl/09_semaforo/README.es.md"><img src="vhdl/09_semaforo/docs/portada.png" alt="Semáforo"></a><br><b><a href="vhdl/09_semaforo/README.es.md">09 · Semáforo</a></b><br><sub>Máquina de estados</sub></td>
<td width="33%"></td>
</tr>
</table>

## Nivel 3 · Comunicación, sonido y memorias

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/10_uart_tx/README.es.md"><img src="vhdl/10_uart_tx/docs/portada.png" alt="UART: transmitir"></a><br><b><a href="vhdl/10_uart_tx/README.es.md">10 · UART: transmitir</a></b><br><sub>De la FPGA a la PC</sub></td>
<td width="33%" valign="top"><a href="vhdl/11_uart_rx/README.es.md"><img src="vhdl/11_uart_rx/docs/portada.png" alt="UART: recibir"></a><br><b><a href="vhdl/11_uart_rx/README.es.md">11 · UART: recibir</a></b><br><sub>De la PC a la FPGA</sub></td>
<td width="33%" valign="top"><a href="vhdl/12_oled/README.es.md"><img src="vhdl/12_oled/docs/portada.png" alt="Texto en la OLED"></a><br><b><a href="vhdl/12_oled/README.es.md">12 · Texto en la OLED</a></b><br><sub>I2C desde cero</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/13_adc_oled/README.es.md"><img src="vhdl/13_adc_oled/docs/portada.png" alt="Voltímetro de 8 canales"></a><br><b><a href="vhdl/13_adc_oled/README.es.md">13 · Voltímetro de 8 canales</a></b><br><sub>ADC por SPI</sub></td>
<td width="33%" valign="top"><a href="vhdl/14_tono/README.es.md"><img src="vhdl/14_tono/docs/portada.png" alt="Teclado de notas"></a><br><b><a href="vhdl/14_tono/README.es.md">14 · Teclado de notas</a></b><br><sub>Sonido por I2S</sub></td>
<td width="33%" valign="top"><a href="vhdl/15_estrellita/README.es.md"><img src="vhdl/15_estrellita/docs/portada.png" alt="Estrellita"></a><br><b><a href="vhdl/15_estrellita/README.es.md">15 · Estrellita</a></b><br><sub>Una melodía en memoria</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/16_uart_teclas/README.es.md"><img src="vhdl/16_uart_teclas/docs/portada.png" alt="Piano desde la PC"></a><br><b><a href="vhdl/16_uart_teclas/README.es.md">16 · Piano desde la PC</a></b><br><sub>Ida y vuelta por la UART</sub></td>
<td width="33%" valign="top"><a href="vhdl/18_microsd/README.es.md"><img src="vhdl/18_microsd/docs/portada.png" alt="Tarjeta microSD"></a><br><b><a href="vhdl/18_microsd/README.es.md">18 · Tarjeta microSD</a></b><br><sub>Leer un sector</sub></td>
<td width="33%" valign="top"><a href="vhdl/19_ethernet/README.es.md"><img src="vhdl/19_ethernet/docs/portada.png" alt="El chip de red"></a><br><b><a href="vhdl/19_ethernet/README.es.md">19 · El chip de red</a></b><br><sub>Leer registros por MDIO</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/20_ping/README.es.md"><img src="vhdl/20_ping/docs/portada.png" alt="Responder a un ping"></a><br><b><a href="vhdl/20_ping/README.es.md">20 · Responder a un ping</a></b><br><sub>Una placa en tu red</sub></td>
<td width="33%" valign="top"><a href="vhdl/21_sdram/README.es.md"><img src="vhdl/21_sdram/docs/portada.png" alt="Prueba de la SDRAM"></a><br><b><a href="vhdl/21_sdram/README.es.md">21 · Prueba de la SDRAM</a></b><br><sub>8 MB dentro del chip</sub></td>
<td width="33%" valign="top"><a href="vhdl/22_flash/README.es.md"><img src="vhdl/22_flash/docs/portada.png" alt="Memoria Flash"></a><br><b><a href="vhdl/22_flash/README.es.md">22 · Memoria Flash</a></b><br><sub>Identificar y leer por SPI</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/29_vumetro/README.es.md"><img src="vhdl/29_vumetro/docs/portada.png" alt="Vúmetro con tu música"></a><br><b><a href="vhdl/29_vumetro/README.es.md">29 · Vúmetro con tu música</a></b><br><sub>Entrada de audio</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Nivel 4 · Video y cámara

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/17_hdmi_barras/README.es.md"><img src="vhdl/17_hdmi_barras/docs/portada.png" alt="HDMI: barras de color"></a><br><b><a href="vhdl/17_hdmi_barras/README.es.md">17 · HDMI: barras de color</a></b><br><sub>Generar video</sub></td>
<td width="33%" valign="top"><a href="vhdl/25_ov7670_gris/README.es.md"><img src="vhdl/25_ov7670_gris/docs/portada.png" alt="Cámara en grises"></a><br><b><a href="vhdl/25_ov7670_gris/README.es.md">25 · Cámara en grises</a></b><br><sub>Capturar una OV7670</sub></td>
<td width="33%" valign="top"><a href="vhdl/26_ov7670_color/README.es.md"><img src="vhdl/26_ov7670_color/docs/portada.png" alt="Cámara a color"></a><br><b><a href="vhdl/26_ov7670_color/README.es.md">26 · Cámara a color</a></b><br><sub>Brillo y color por separado</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/27_ov7670_sdram/README.es.md"><img src="vhdl/27_ov7670_sdram/docs/portada.png" alt="Cámara a 640×480"></a><br><b><a href="vhdl/27_ov7670_sdram/README.es.md">27 · Cámara a 640×480</a></b><br><sub>Tres cuadros en la SDRAM</sub></td>
<td width="33%" valign="top"><a href="vhdl/28_bsram_vs_sdram/README.es.md"><img src="vhdl/28_bsram_vs_sdram/docs/portada.png" alt="BSRAM contra SDRAM"></a><br><b><a href="vhdl/28_bsram_vs_sdram/README.es.md">28 · BSRAM contra SDRAM</a></b><br><sub>Comparar memorias</sub></td>
<td width="33%"></td>
</tr>
</table>

## Buscar por periférico

| Periférico | Ejemplos |
|---|---|
| LEDs | [01](vhdl/01_interruptores/README.es.md) [02](vhdl/02_compuertas/README.es.md) [03](vhdl/03_binario_oled/README.es.md) [04](vhdl/04_parpadeo/README.es.md) [05](vhdl/05_barrido/README.es.md) [06](vhdl/06_contador/README.es.md) [07](vhdl/07_pulsadores/README.es.md) [08](vhdl/08_pwm/README.es.md) [09](vhdl/09_semaforo/README.es.md) [11](vhdl/11_uart_rx/README.es.md) [13](vhdl/13_adc_oled/README.es.md) [14](vhdl/14_tono/README.es.md) [15](vhdl/15_estrellita/README.es.md) [16](vhdl/16_uart_teclas/README.es.md) [18](vhdl/18_microsd/README.es.md) [19](vhdl/19_ethernet/README.es.md) [20](vhdl/20_ping/README.es.md) [21](vhdl/21_sdram/README.es.md) [22](vhdl/22_flash/README.es.md) [29](vhdl/29_vumetro/README.es.md) |
| Interruptores | [01](vhdl/01_interruptores/README.es.md) [02](vhdl/02_compuertas/README.es.md) [03](vhdl/03_binario_oled/README.es.md) [06](vhdl/06_contador/README.es.md) [13](vhdl/13_adc_oled/README.es.md) [14](vhdl/14_tono/README.es.md) [25](vhdl/25_ov7670_gris/README.es.md) [26](vhdl/26_ov7670_color/README.es.md) [27](vhdl/27_ov7670_sdram/README.es.md) [28](vhdl/28_bsram_vs_sdram/README.es.md) [29](vhdl/29_vumetro/README.es.md) |
| Pulsadores | [06](vhdl/06_contador/README.es.md) [07](vhdl/07_pulsadores/README.es.md) [09](vhdl/09_semaforo/README.es.md) [18](vhdl/18_microsd/README.es.md) [22](vhdl/22_flash/README.es.md) |
| Pantalla OLED | [03](vhdl/03_binario_oled/README.es.md) [06](vhdl/06_contador/README.es.md) [09](vhdl/09_semaforo/README.es.md) [12](vhdl/12_oled/README.es.md) [13](vhdl/13_adc_oled/README.es.md) [18](vhdl/18_microsd/README.es.md) [19](vhdl/19_ethernet/README.es.md) [20](vhdl/20_ping/README.es.md) [21](vhdl/21_sdram/README.es.md) [22](vhdl/22_flash/README.es.md) |
| UART | [10](vhdl/10_uart_tx/README.es.md) [11](vhdl/11_uart_rx/README.es.md) [15](vhdl/15_estrellita/README.es.md) [16](vhdl/16_uart_teclas/README.es.md) [20](vhdl/20_ping/README.es.md) [21](vhdl/21_sdram/README.es.md) [22](vhdl/22_flash/README.es.md) [29](vhdl/29_vumetro/README.es.md) |
| ADC | [13](vhdl/13_adc_oled/README.es.md) |
| Salida de audio | [14](vhdl/14_tono/README.es.md) [15](vhdl/15_estrellita/README.es.md) [16](vhdl/16_uart_teclas/README.es.md) [29](vhdl/29_vumetro/README.es.md) |
| Entrada de audio | [29](vhdl/29_vumetro/README.es.md) |
| microSD | [18](vhdl/18_microsd/README.es.md) |
| Ethernet | [19](vhdl/19_ethernet/README.es.md) [20](vhdl/20_ping/README.es.md) |
| SDRAM | [21](vhdl/21_sdram/README.es.md) [27](vhdl/27_ov7670_sdram/README.es.md) [28](vhdl/28_bsram_vs_sdram/README.es.md) |
| Flash SPI | [22](vhdl/22_flash/README.es.md) |
| HDMI | [17](vhdl/17_hdmi_barras/README.es.md) [25](vhdl/25_ov7670_gris/README.es.md) [26](vhdl/26_ov7670_color/README.es.md) [27](vhdl/27_ov7670_sdram/README.es.md) [28](vhdl/28_bsram_vs_sdram/README.es.md) |
| Cámara OV7670 | [25](vhdl/25_ov7670_gris/README.es.md) [26](vhdl/26_ov7670_color/README.es.md) [27](vhdl/27_ov7670_sdram/README.es.md) [28](vhdl/28_bsram_vs_sdram/README.es.md) |

El 23 y el 24 están reservados.
