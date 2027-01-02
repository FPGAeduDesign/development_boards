# Explorer Lite-1k · Ejemplos

[English](README.md) · [La placa](../README.es.md)

**18 proyectos en VHDL**, de la primera compuerta a las pantallas por I2C. Se compilan y cargan con herramientas libres desde VS Code.

Instala la extensión [FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign), abre la carpeta de un ejemplo y pulsa **Build and Program**.

## Descargar solo estos ejemplos

Sin bajar todo el repositorio (unos 7 MB). Necesitas [Git](https://git-scm.com/downloads); los comandos son los mismos en Linux y en Windows:

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/FPGAeduDesign/development_boards.git ejemplos-lite-1k
cd ejemplos-lite-1k
git sparse-checkout set Explorer-Lite-1k/examples
```

Los ejemplos quedan en `ejemplos-lite-1k/Explorer-Lite-1k/examples/vhdl`. Para actualizarlos después, usa `git pull` en esa carpeta.

## Nivel 1 · Lógica y primeros tiempos

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/01_interruptores/README.es.md"><img src="vhdl/01_interruptores/docs/portada.png" alt="Interruptores → LEDs"></a><br><b><a href="vhdl/01_interruptores/README.es.md">01 · Interruptores → LEDs</a></b></td>
<td width="33%" valign="top"><a href="vhdl/02_compuertas/README.es.md"><img src="vhdl/02_compuertas/docs/portada.png" alt="Compuertas lógicas"></a><br><b><a href="vhdl/02_compuertas/README.es.md">02 · Compuertas lógicas</a></b></td>
<td width="33%" valign="top"><a href="vhdl/03_binario_display/README.es.md"><img src="vhdl/03_binario_display/docs/portada.png" alt="Binario a display"></a><br><b><a href="vhdl/03_binario_display/README.es.md">03 · Binario a display</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/04_parpadeo/README.es.md"><img src="vhdl/04_parpadeo/docs/portada.png" alt="Parpadeo de un LED"></a><br><b><a href="vhdl/04_parpadeo/README.es.md">04 · Parpadeo de un LED</a></b></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Nivel 2 · Circuitos secuenciales

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/05_barrido/README.es.md"><img src="vhdl/05_barrido/docs/portada.png" alt="Barrido de LEDs"></a><br><b><a href="vhdl/05_barrido/README.es.md">05 · Barrido de LEDs</a></b></td>
<td width="33%" valign="top"><a href="vhdl/06_contador/README.es.md"><img src="vhdl/06_contador/docs/portada.png" alt="Contador en el display"></a><br><b><a href="vhdl/06_contador/README.es.md">06 · Contador en el display</a></b></td>
<td width="33%" valign="top"><a href="vhdl/07_pulsadores/README.es.md"><img src="vhdl/07_pulsadores/docs/portada.png" alt="Contador manual"></a><br><b><a href="vhdl/07_pulsadores/README.es.md">07 · Contador manual</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/08_rgb_pwm/README.es.md"><img src="vhdl/08_rgb_pwm/docs/portada.png" alt="LED RGB con PWM"></a><br><b><a href="vhdl/08_rgb_pwm/README.es.md">08 · LED RGB con PWM</a></b></td>
<td width="33%" valign="top"><a href="vhdl/09_semaforo/README.es.md"><img src="vhdl/09_semaforo/docs/portada.png" alt="Semáforo"></a><br><b><a href="vhdl/09_semaforo/README.es.md">09 · Semáforo</a></b></td>
<td width="33%"></td>
</tr>
</table>

## Nivel 3 · Comunicación y pantallas

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/10_uart_tx/README.es.md"><img src="vhdl/10_uart_tx/docs/portada.png" alt="UART: transmitir"></a><br><b><a href="vhdl/10_uart_tx/README.es.md">10 · UART: transmitir</a></b></td>
<td width="33%" valign="top"><a href="vhdl/11_uart_rx/README.es.md"><img src="vhdl/11_uart_rx/docs/portada.png" alt="UART: recibir"></a><br><b><a href="vhdl/11_uart_rx/README.es.md">11 · UART: recibir</a></b></td>
<td width="33%" valign="top"><a href="vhdl/12_escaner_i2c/README.es.md"><img src="vhdl/12_escaner_i2c/docs/portada.png" alt="Escáner I2C"></a><br><b><a href="vhdl/12_escaner_i2c/README.es.md">12 · Escáner I2C</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/13_oled/README.es.md"><img src="vhdl/13_oled/docs/portada.png" alt="Texto en OLED"></a><br><b><a href="vhdl/13_oled/README.es.md">13 · Texto en OLED</a></b></td>
<td width="33%" valign="top"><a href="vhdl/14_lcd_i2c/README.es.md"><img src="vhdl/14_lcd_i2c/docs/portada.png" alt="Texto en LCD 16×2"></a><br><b><a href="vhdl/14_lcd_i2c/README.es.md">14 · Texto en LCD 16×2</a></b></td>
<td width="33%" valign="top"><a href="vhdl/15_teclado/README.es.md"><img src="vhdl/15_teclado/docs/portada.png" alt="Teclado 4×4"></a><br><b><a href="vhdl/15_teclado/README.es.md">15 · Teclado 4×4</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/16_oled_sh1106/README.es.md"><img src="vhdl/16_oled_sh1106/docs/portada.png" alt="OLED de 1,3&quot;"></a><br><b><a href="vhdl/16_oled_sh1106/README.es.md">16 · OLED de 1,3"</a></b></td>
<td width="33%" valign="top"><a href="vhdl/17_distancia/README.es.md"><img src="vhdl/17_distancia/docs/portada.png" alt="Regla con ultrasonido"></a><br><b><a href="vhdl/17_distancia/README.es.md">17 · Regla con ultrasonido</a></b></td>
<td width="33%" valign="top"><a href="vhdl/18_distancia_oled/README.es.md"><img src="vhdl/18_distancia_oled/docs/portada.png" alt="Regla con OLED"></a><br><b><a href="vhdl/18_distancia_oled/README.es.md">18 · Regla con OLED</a></b></td>
</tr>
</table>
