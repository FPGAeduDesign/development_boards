# Explorer Edge-9k · Ejemplos

[English](README.md)

**21 proyectos en VHDL**, de la primera compuerta a la cámara por HDMI. Se compilan y cargan con herramientas libres desde VS Code.

Instala la extensión [FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign), abre la carpeta de un ejemplo y pulsa **Build and Program**.

## Descargar solo estos ejemplos

Sin bajar todo el repositorio (unos 13 MB). Necesitas [Git](https://git-scm.com/downloads); los comandos son los mismos en Linux y en Windows:

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/FPGAeduDesign/development_boards.git ejemplos-edge-9k
cd ejemplos-edge-9k
git sparse-checkout set Explorer-Edge-9k/examples
```

Los ejemplos quedan en `ejemplos-edge-9k/Explorer-Edge-9k/examples/vhdl`. Para actualizarlos después, usa `git pull` en esa carpeta.

## Nivel 1 · Lógica y primeros tiempos

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/01_interruptores/README.es.md"><img src="vhdl/01_interruptores/docs/portada.png" alt="Interruptores → LEDs"></a><br><b><a href="vhdl/01_interruptores/README.es.md">01 · Interruptores → LEDs</a></b><br><sub>Entradas y salidas</sub></td>
<td width="33%" valign="top"><a href="vhdl/02_compuertas/README.es.md"><img src="vhdl/02_compuertas/docs/portada.png" alt="Compuertas lógicas"></a><br><b><a href="vhdl/02_compuertas/README.es.md">02 · Compuertas lógicas</a></b><br><sub>AND, OR, XOR y sus negadas</sub></td>
<td width="33%" valign="top"><a href="vhdl/03_binario_display/README.es.md"><img src="vhdl/03_binario_display/docs/portada.png" alt="Binario a display"></a><br><b><a href="vhdl/03_binario_display/README.es.md">03 · Binario a display</a></b><br><sub>Decodificador de 7 segmentos</sub></td>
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
<td width="33%" valign="top"><a href="vhdl/06_contador/README.es.md"><img src="vhdl/06_contador/docs/portada.png" alt="Contador en el display"></a><br><b><a href="vhdl/06_contador/README.es.md">06 · Contador en el display</a></b><br><sub>BCD y multiplexado</sub></td>
<td width="33%" valign="top"><a href="vhdl/07_pulsadores/README.es.md"><img src="vhdl/07_pulsadores/docs/portada.png" alt="Contador manual"></a><br><b><a href="vhdl/07_pulsadores/README.es.md">07 · Contador manual</a></b><br><sub>Antirrebote de botones</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/08_rgb_pwm/README.es.md"><img src="vhdl/08_rgb_pwm/docs/portada.png" alt="LED RGB con PWM"></a><br><b><a href="vhdl/08_rgb_pwm/README.es.md">08 · LED RGB con PWM</a></b><br><sub>Brillo y mezcla de color</sub></td>
<td width="33%" valign="top"><a href="vhdl/09_semaforo/README.es.md"><img src="vhdl/09_semaforo/docs/portada.png" alt="Semáforo"></a><br><b><a href="vhdl/09_semaforo/README.es.md">09 · Semáforo</a></b><br><sub>Máquina de estados</sub></td>
<td width="33%"></td>
</tr>
</table>

## Nivel 3 · Comunicación y memorias

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/10_uart_tx/README.es.md"><img src="vhdl/10_uart_tx/docs/portada.png" alt="UART: transmitir"></a><br><b><a href="vhdl/10_uart_tx/README.es.md">10 · UART: transmitir</a></b><br><sub>De la FPGA a la PC</sub></td>
<td width="33%" valign="top"><a href="vhdl/11_uart_rx/README.es.md"><img src="vhdl/11_uart_rx/docs/portada.png" alt="UART: recibir"></a><br><b><a href="vhdl/11_uart_rx/README.es.md">11 · UART: recibir</a></b><br><sub>De la PC a la FPGA</sub></td>
<td width="33%" valign="top"><a href="vhdl/12_adc_oled/README.es.md"><img src="vhdl/12_adc_oled/docs/portada.png" alt="ADC en OLED"></a><br><b><a href="vhdl/12_adc_oled/README.es.md">12 · ADC en OLED</a></b><br><sub>Leer un voltaje</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/13_flash_spi/README.es.md"><img src="vhdl/13_flash_spi/docs/portada.png" alt="Flash SPI"></a><br><b><a href="vhdl/13_flash_spi/README.es.md">13 · Flash SPI</a></b><br><sub>Protocolo SPI</sub></td>
<td width="33%" valign="top"><a href="vhdl/16_psram/README.es.md"><img src="vhdl/16_psram/docs/portada.png" alt="Prueba de la PSRAM"></a><br><b><a href="vhdl/16_psram/README.es.md">16 · Prueba de la PSRAM</a></b><br><sub>8 MB de memoria interna</sub></td>
<td width="33%" valign="top"><a href="vhdl/19_microsd/README.es.md"><img src="vhdl/19_microsd/docs/portada.png" alt="Tarjeta microSD"></a><br><b><a href="vhdl/19_microsd/README.es.md">19 · Tarjeta microSD</a></b><br><sub>Leer un sector</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/22_escaner_i2c/README.es.md"><img src="vhdl/22_escaner_i2c/docs/portada.png" alt="Escáner I2C"></a><br><b><a href="vhdl/22_escaner_i2c/README.es.md">22 · Escáner I2C</a></b><br><sub>Encontrar dispositivos</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Nivel 4 · Video y cámara

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/14_hdmi_barras/README.es.md"><img src="vhdl/14_hdmi_barras/docs/portada.png" alt="HDMI: barras de color"></a><br><b><a href="vhdl/14_hdmi_barras/README.es.md">14 · HDMI: barras de color</a></b><br><sub>Generar video</sub></td>
<td width="33%" valign="top"><a href="vhdl/15_camara_hdmi/README.es.md"><img src="vhdl/15_camara_hdmi/docs/portada.png" alt="Cámara en el monitor"></a><br><b><a href="vhdl/15_camara_hdmi/README.es.md">15 · Cámara en el monitor</a></b><br><sub>Capturar una OV2640</sub></td>
<td width="33%" valign="top"><a href="vhdl/17_camara_psram/README.es.md"><img src="vhdl/17_camara_psram/docs/portada.png" alt="Cámara sin tearing"></a><br><b><a href="vhdl/17_camara_psram/README.es.md">17 · Cámara sin tearing</a></b><br><sub>Triple memoria de cuadro</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/18_bsram_vs_psram/README.es.md"><img src="vhdl/18_bsram_vs_psram/docs/portada.png" alt="BSRAM contra PSRAM"></a><br><b><a href="vhdl/18_bsram_vs_psram/README.es.md">18 · BSRAM contra PSRAM</a></b><br><sub>Comparar memorias</sub></td>
<td width="33%" valign="top"><a href="vhdl/20_camara_720p/README.es.md"><img src="vhdl/20_camara_720p/docs/portada.png" alt="Cámara a 720p"></a><br><b><a href="vhdl/20_camara_720p/README.es.md">20 · Cámara a 720p</a></b><br><sub>Video en alta resolución</sub></td>
<td width="33%" valign="top"><a href="vhdl/23_ov7670_color/README.es.md"><img src="vhdl/23_ov7670_color/docs/portada.png" alt="Cámara OV7670 a color"></a><br><b><a href="vhdl/23_ov7670_color/README.es.md">23 · Cámara OV7670 a color</a></b><br><sub>De YUV a RGB</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/24_ov7670_vga/README.es.md"><img src="vhdl/24_ov7670_vga/docs/portada.png" alt="Cámara OV7670 a 640×480"></a><br><b><a href="vhdl/24_ov7670_vga/README.es.md">24 · Cámara OV7670 a 640×480</a></b><br><sub>PSRAM a 84 MB/s</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Buscar por periférico

| Periférico | Ejemplos |
|---|---|
| LEDs | [01](vhdl/01_interruptores/README.es.md "Interruptores → LEDs") · [02](vhdl/02_compuertas/README.es.md "Compuertas lógicas") · [04](vhdl/04_parpadeo/README.es.md "Parpadeo de un LED") · [05](vhdl/05_barrido/README.es.md "Barrido de 8 LEDs") · [16](vhdl/16_psram/README.es.md "Prueba de la PSRAM") |
| Interruptores DIP | [01](vhdl/01_interruptores/README.es.md "Interruptores → LEDs") · [02](vhdl/02_compuertas/README.es.md "Compuertas lógicas") · [03](vhdl/03_binario_display/README.es.md "Binario a display") · [06](vhdl/06_contador/README.es.md "Contador en el display") · [13](vhdl/13_flash_spi/README.es.md "Flash SPI") · [15](vhdl/15_camara_hdmi/README.es.md "Cámara en el monitor") · [16](vhdl/16_psram/README.es.md "Prueba de la PSRAM") · [17](vhdl/17_camara_psram/README.es.md "Cámara sin tearing") · [18](vhdl/18_bsram_vs_psram/README.es.md "BSRAM contra PSRAM") · [19](vhdl/19_microsd/README.es.md "Tarjeta microSD") · [20](vhdl/20_camara_720p/README.es.md "Cámara a 720p") · [23](vhdl/23_ov7670_color/README.es.md "Cámara OV7670 a color") · [24](vhdl/24_ov7670_vga/README.es.md "Cámara OV7670 a 640×480") |
| Pulsadores | [06](vhdl/06_contador/README.es.md "Contador en el display") · [07](vhdl/07_pulsadores/README.es.md "Contador manual") · [08](vhdl/08_rgb_pwm/README.es.md "LED RGB con PWM") · [09](vhdl/09_semaforo/README.es.md "Semáforo") · [19](vhdl/19_microsd/README.es.md "Tarjeta microSD") |
| Display de 7 segmentos | [03](vhdl/03_binario_display/README.es.md "Binario a display") · [06](vhdl/06_contador/README.es.md "Contador en el display") · [07](vhdl/07_pulsadores/README.es.md "Contador manual") · [09](vhdl/09_semaforo/README.es.md "Semáforo") · [11](vhdl/11_uart_rx/README.es.md "UART: recibir") · [12](vhdl/12_adc_oled/README.es.md "ADC en OLED") · [13](vhdl/13_flash_spi/README.es.md "Flash SPI") · [16](vhdl/16_psram/README.es.md "Prueba de la PSRAM") · [19](vhdl/19_microsd/README.es.md "Tarjeta microSD") · [22](vhdl/22_escaner_i2c/README.es.md "Escáner I2C") |
| LED RGB | [08](vhdl/08_rgb_pwm/README.es.md "LED RGB con PWM") · [09](vhdl/09_semaforo/README.es.md "Semáforo") |
| UART | [10](vhdl/10_uart_tx/README.es.md "UART: transmitir") · [11](vhdl/11_uart_rx/README.es.md "UART: recibir") · [19](vhdl/19_microsd/README.es.md "Tarjeta microSD") · [22](vhdl/22_escaner_i2c/README.es.md "Escáner I2C") |
| OLED | [12](vhdl/12_adc_oled/README.es.md "ADC en OLED") · [22](vhdl/22_escaner_i2c/README.es.md "Escáner I2C") |
| ADC | [12](vhdl/12_adc_oled/README.es.md "ADC en OLED") · [22](vhdl/22_escaner_i2c/README.es.md "Escáner I2C") |
| Flash SPI | [13](vhdl/13_flash_spi/README.es.md "Flash SPI") |
| PSRAM | [16](vhdl/16_psram/README.es.md "Prueba de la PSRAM") · [17](vhdl/17_camara_psram/README.es.md "Cámara sin tearing") · [18](vhdl/18_bsram_vs_psram/README.es.md "BSRAM contra PSRAM") · [20](vhdl/20_camara_720p/README.es.md "Cámara a 720p") · [23](vhdl/23_ov7670_color/README.es.md "Cámara OV7670 a color") · [24](vhdl/24_ov7670_vga/README.es.md "Cámara OV7670 a 640×480") |
| microSD | [19](vhdl/19_microsd/README.es.md "Tarjeta microSD") |
| HDMI | [14](vhdl/14_hdmi_barras/README.es.md "HDMI: barras de color") · [15](vhdl/15_camara_hdmi/README.es.md "Cámara en el monitor") · [17](vhdl/17_camara_psram/README.es.md "Cámara sin tearing") · [18](vhdl/18_bsram_vs_psram/README.es.md "BSRAM contra PSRAM") · [20](vhdl/20_camara_720p/README.es.md "Cámara a 720p") · [23](vhdl/23_ov7670_color/README.es.md "Cámara OV7670 a color") · [24](vhdl/24_ov7670_vga/README.es.md "Cámara OV7670 a 640×480") |
| Cámara OV2640 | [15](vhdl/15_camara_hdmi/README.es.md "Cámara en el monitor") · [17](vhdl/17_camara_psram/README.es.md "Cámara sin tearing") · [18](vhdl/18_bsram_vs_psram/README.es.md "BSRAM contra PSRAM") · [20](vhdl/20_camara_720p/README.es.md "Cámara a 720p") |
| Cámara OV7670 | [23](vhdl/23_ov7670_color/README.es.md "Cámara OV7670 a color") · [24](vhdl/24_ov7670_vga/README.es.md "Cámara OV7670 a 640×480") |
