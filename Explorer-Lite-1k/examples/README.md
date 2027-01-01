# Explorer Lite-1k · Examples

[Español](README.es.md) · [Board](../README.md)

**18 VHDL projects**, from the first gate to I2C displays. They are built and programmed with open tools from VS Code.

Install [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode), open an example folder and press **Build and Program**.

## Download only these examples

Without the whole repository (about 7 MB). You need [Git](https://git-scm.com/downloads); the commands are the same on Linux and Windows:

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/FPGAeduDesign/development_boards.git ejemplos-lite-1k
cd ejemplos-lite-1k
git sparse-checkout set Explorer-Lite-1k/examples
```

The examples are in `ejemplos-lite-1k/Explorer-Lite-1k/examples/vhdl`. To update them later, run `git pull` in that folder.

## Level 1 · Logic and first timing

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/01_interruptores/README.md"><img src="vhdl/01_interruptores/docs/portada.png" alt="Switches → LEDs"></a><br><b><a href="vhdl/01_interruptores/README.md">01 · Switches → LEDs</a></b></td>
<td width="33%" valign="top"><a href="vhdl/02_compuertas/README.md"><img src="vhdl/02_compuertas/docs/portada.png" alt="Logic gates"></a><br><b><a href="vhdl/02_compuertas/README.md">02 · Logic gates</a></b></td>
<td width="33%" valign="top"><a href="vhdl/03_binario_display/README.md"><img src="vhdl/03_binario_display/docs/portada.png" alt="Binary to display"></a><br><b><a href="vhdl/03_binario_display/README.md">03 · Binary to display</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/04_parpadeo/README.md"><img src="vhdl/04_parpadeo/docs/portada.png" alt="Blinking an LED"></a><br><b><a href="vhdl/04_parpadeo/README.md">04 · Blinking an LED</a></b></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Level 2 · Sequential circuits

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/05_barrido/README.md"><img src="vhdl/05_barrido/docs/portada.png" alt="LED sweep"></a><br><b><a href="vhdl/05_barrido/README.md">05 · LED sweep</a></b></td>
<td width="33%" valign="top"><a href="vhdl/06_contador/README.md"><img src="vhdl/06_contador/docs/portada.png" alt="Counter on the display"></a><br><b><a href="vhdl/06_contador/README.md">06 · Counter on the display</a></b></td>
<td width="33%" valign="top"><a href="vhdl/07_pulsadores/README.md"><img src="vhdl/07_pulsadores/docs/portada.png" alt="Manual counter"></a><br><b><a href="vhdl/07_pulsadores/README.md">07 · Manual counter</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/08_rgb_pwm/README.md"><img src="vhdl/08_rgb_pwm/docs/portada.png" alt="RGB LED with PWM"></a><br><b><a href="vhdl/08_rgb_pwm/README.md">08 · RGB LED with PWM</a></b></td>
<td width="33%" valign="top"><a href="vhdl/09_semaforo/README.md"><img src="vhdl/09_semaforo/docs/portada.png" alt="Traffic light"></a><br><b><a href="vhdl/09_semaforo/README.md">09 · Traffic light</a></b></td>
<td width="33%"></td>
</tr>
</table>

## Level 3 · Communication and displays

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/10_uart_tx/README.md"><img src="vhdl/10_uart_tx/docs/portada.png" alt="UART: transmit"></a><br><b><a href="vhdl/10_uart_tx/README.md">10 · UART: transmit</a></b></td>
<td width="33%" valign="top"><a href="vhdl/11_uart_rx/README.md"><img src="vhdl/11_uart_rx/docs/portada.png" alt="UART: receive"></a><br><b><a href="vhdl/11_uart_rx/README.md">11 · UART: receive</a></b></td>
<td width="33%" valign="top"><a href="vhdl/12_escaner_i2c/README.md"><img src="vhdl/12_escaner_i2c/docs/portada.png" alt="I2C scanner"></a><br><b><a href="vhdl/12_escaner_i2c/README.md">12 · I2C scanner</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/13_oled/README.md"><img src="vhdl/13_oled/docs/portada.png" alt="Text on an OLED"></a><br><b><a href="vhdl/13_oled/README.md">13 · Text on an OLED</a></b></td>
<td width="33%" valign="top"><a href="vhdl/14_lcd_i2c/README.md"><img src="vhdl/14_lcd_i2c/docs/portada.png" alt="Text on a 16×2 LCD"></a><br><b><a href="vhdl/14_lcd_i2c/README.md">14 · Text on a 16×2 LCD</a></b></td>
<td width="33%" valign="top"><a href="vhdl/15_teclado/README.md"><img src="vhdl/15_teclado/docs/portada.png" alt="4×4 keypad"></a><br><b><a href="vhdl/15_teclado/README.md">15 · 4×4 keypad</a></b></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/16_oled_sh1106/README.md"><img src="vhdl/16_oled_sh1106/docs/portada.png" alt="1.3&quot; OLED"></a><br><b><a href="vhdl/16_oled_sh1106/README.md">16 · 1.3" OLED</a></b></td>
<td width="33%" valign="top"><a href="vhdl/17_distancia/README.md"><img src="vhdl/17_distancia/docs/portada.png" alt="Ultrasonic ruler"></a><br><b><a href="vhdl/17_distancia/README.md">17 · Ultrasonic ruler</a></b></td>
<td width="33%" valign="top"><a href="vhdl/18_distancia_oled/README.md"><img src="vhdl/18_distancia_oled/docs/portada.png" alt="Ruler on an OLED"></a><br><b><a href="vhdl/18_distancia_oled/README.md">18 · Ruler on an OLED</a></b></td>
</tr>
</table>
