# Explorer Edge-9k · Examples

[Español](README.es.md)

**21 VHDL projects**, from the first gate to a camera over HDMI. Build and program them with open-source tools from VS Code.

Install the extension [FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign), open an example folder and press **Build and Program**.

## Download only these examples

Without the whole repository (about 13 MB). You need [Git](https://git-scm.com/downloads); the commands are the same on Linux and Windows:

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/FPGAeduDesign/development_boards.git ejemplos-edge-9k
cd ejemplos-edge-9k
git sparse-checkout set Explorer-Edge-9k/examples
```

The examples are in `ejemplos-edge-9k/Explorer-Edge-9k/examples/vhdl`. To update them later, run `git pull` in that folder.

## Level 1 · Logic and first timing

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/01_interruptores/README.md"><img src="vhdl/01_interruptores/docs/portada.png" alt="Switches → LEDs"></a><br><b><a href="vhdl/01_interruptores/README.md">01 · Switches → LEDs</a></b><br><sub>Inputs and outputs</sub></td>
<td width="33%" valign="top"><a href="vhdl/02_compuertas/README.md"><img src="vhdl/02_compuertas/docs/portada.png" alt="Logic gates"></a><br><b><a href="vhdl/02_compuertas/README.md">02 · Logic gates</a></b><br><sub>AND, OR, XOR and their inverses</sub></td>
<td width="33%" valign="top"><a href="vhdl/03_binario_display/README.md"><img src="vhdl/03_binario_display/docs/portada.png" alt="Binary to display"></a><br><b><a href="vhdl/03_binario_display/README.md">03 · Binary to display</a></b><br><sub>7-segment decoder</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/04_parpadeo/README.md"><img src="vhdl/04_parpadeo/docs/portada.png" alt="Blinking an LED"></a><br><b><a href="vhdl/04_parpadeo/README.md">04 · Blinking an LED</a></b><br><sub>Dividing the clock</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Level 2 · Sequential circuits

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/05_barrido/README.md"><img src="vhdl/05_barrido/docs/portada.png" alt="8-LED sweep"></a><br><b><a href="vhdl/05_barrido/README.md">05 · 8-LED sweep</a></b><br><sub>Shift register</sub></td>
<td width="33%" valign="top"><a href="vhdl/06_contador/README.md"><img src="vhdl/06_contador/docs/portada.png" alt="Counter on the display"></a><br><b><a href="vhdl/06_contador/README.md">06 · Counter on the display</a></b><br><sub>BCD and multiplexing</sub></td>
<td width="33%" valign="top"><a href="vhdl/07_pulsadores/README.md"><img src="vhdl/07_pulsadores/docs/portada.png" alt="Manual counter"></a><br><b><a href="vhdl/07_pulsadores/README.md">07 · Manual counter</a></b><br><sub>Button debouncing</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/08_rgb_pwm/README.md"><img src="vhdl/08_rgb_pwm/docs/portada.png" alt="RGB LED with PWM"></a><br><b><a href="vhdl/08_rgb_pwm/README.md">08 · RGB LED with PWM</a></b><br><sub>Brightness and color mixing</sub></td>
<td width="33%" valign="top"><a href="vhdl/09_semaforo/README.md"><img src="vhdl/09_semaforo/docs/portada.png" alt="Traffic light"></a><br><b><a href="vhdl/09_semaforo/README.md">09 · Traffic light</a></b><br><sub>State machine</sub></td>
<td width="33%"></td>
</tr>
</table>

## Level 3 · Communication and memories

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/10_uart_tx/README.md"><img src="vhdl/10_uart_tx/docs/portada.png" alt="UART: transmit"></a><br><b><a href="vhdl/10_uart_tx/README.md">10 · UART: transmit</a></b><br><sub>From the FPGA to the PC</sub></td>
<td width="33%" valign="top"><a href="vhdl/11_uart_rx/README.md"><img src="vhdl/11_uart_rx/docs/portada.png" alt="UART: receive"></a><br><b><a href="vhdl/11_uart_rx/README.md">11 · UART: receive</a></b><br><sub>From the PC to the FPGA</sub></td>
<td width="33%" valign="top"><a href="vhdl/12_adc_oled/README.md"><img src="vhdl/12_adc_oled/docs/portada.png" alt="ADC on the OLED"></a><br><b><a href="vhdl/12_adc_oled/README.md">12 · ADC on the OLED</a></b><br><sub>Reading a voltage</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/13_flash_spi/README.md"><img src="vhdl/13_flash_spi/docs/portada.png" alt="SPI flash"></a><br><b><a href="vhdl/13_flash_spi/README.md">13 · SPI flash</a></b><br><sub>The SPI protocol</sub></td>
<td width="33%" valign="top"><a href="vhdl/16_psram/README.md"><img src="vhdl/16_psram/docs/portada.png" alt="PSRAM test"></a><br><b><a href="vhdl/16_psram/README.md">16 · PSRAM test</a></b><br><sub>8 MB of on-chip memory</sub></td>
<td width="33%" valign="top"><a href="vhdl/19_microsd/README.md"><img src="vhdl/19_microsd/docs/portada.png" alt="microSD card"></a><br><b><a href="vhdl/19_microsd/README.md">19 · microSD card</a></b><br><sub>Reading a sector</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/22_escaner_i2c/README.md"><img src="vhdl/22_escaner_i2c/docs/portada.png" alt="I2C scanner"></a><br><b><a href="vhdl/22_escaner_i2c/README.md">22 · I2C scanner</a></b><br><sub>Finding devices</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Level 4 · Video and camera

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/14_hdmi_barras/README.md"><img src="vhdl/14_hdmi_barras/docs/portada.png" alt="HDMI: color bars"></a><br><b><a href="vhdl/14_hdmi_barras/README.md">14 · HDMI: color bars</a></b><br><sub>Generating video</sub></td>
<td width="33%" valign="top"><a href="vhdl/15_camara_hdmi/README.md"><img src="vhdl/15_camara_hdmi/docs/portada.png" alt="Camera on the monitor"></a><br><b><a href="vhdl/15_camara_hdmi/README.md">15 · Camera on the monitor</a></b><br><sub>Capturing an OV2640</sub></td>
<td width="33%" valign="top"><a href="vhdl/17_camara_psram/README.md"><img src="vhdl/17_camara_psram/docs/portada.png" alt="Camera without tearing"></a><br><b><a href="vhdl/17_camara_psram/README.md">17 · Camera without tearing</a></b><br><sub>Triple frame buffer</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/18_bsram_vs_psram/README.md"><img src="vhdl/18_bsram_vs_psram/docs/portada.png" alt="BSRAM vs PSRAM"></a><br><b><a href="vhdl/18_bsram_vs_psram/README.md">18 · BSRAM vs PSRAM</a></b><br><sub>Comparing memories</sub></td>
<td width="33%" valign="top"><a href="vhdl/20_camara_720p/README.md"><img src="vhdl/20_camara_720p/docs/portada.png" alt="720p camera"></a><br><b><a href="vhdl/20_camara_720p/README.md">20 · 720p camera</a></b><br><sub>High-resolution video</sub></td>
<td width="33%" valign="top"><a href="vhdl/23_ov7670_color/README.md"><img src="vhdl/23_ov7670_color/docs/portada.png" alt="OV7670 color camera"></a><br><b><a href="vhdl/23_ov7670_color/README.md">23 · OV7670 color camera</a></b><br><sub>From YUV to RGB</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/24_ov7670_vga/README.md"><img src="vhdl/24_ov7670_vga/docs/portada.png" alt="OV7670 camera at 640×480"></a><br><b><a href="vhdl/24_ov7670_vga/README.md">24 · OV7670 camera at 640×480</a></b><br><sub>PSRAM at 84 MB/s</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Find by peripheral

| Peripheral | Examples |
|---|---|
| LEDs | [01](vhdl/01_interruptores/README.md "Switches → LEDs") · [02](vhdl/02_compuertas/README.md "Logic gates") · [04](vhdl/04_parpadeo/README.md "Blinking an LED") · [05](vhdl/05_barrido/README.md "8-LED sweep") · [16](vhdl/16_psram/README.md "PSRAM test") |
| DIP switches | [01](vhdl/01_interruptores/README.md "Switches → LEDs") · [02](vhdl/02_compuertas/README.md "Logic gates") · [03](vhdl/03_binario_display/README.md "Binary to display") · [06](vhdl/06_contador/README.md "Counter on the display") · [13](vhdl/13_flash_spi/README.md "SPI flash") · [15](vhdl/15_camara_hdmi/README.md "Camera on the monitor") · [16](vhdl/16_psram/README.md "PSRAM test") · [17](vhdl/17_camara_psram/README.md "Camera without tearing") · [18](vhdl/18_bsram_vs_psram/README.md "BSRAM vs PSRAM") · [19](vhdl/19_microsd/README.md "microSD card") · [20](vhdl/20_camara_720p/README.md "720p camera") · [23](vhdl/23_ov7670_color/README.md "OV7670 color camera") · [24](vhdl/24_ov7670_vga/README.md "OV7670 camera at 640×480") |
| Push buttons | [06](vhdl/06_contador/README.md "Counter on the display") · [07](vhdl/07_pulsadores/README.md "Manual counter") · [08](vhdl/08_rgb_pwm/README.md "RGB LED with PWM") · [09](vhdl/09_semaforo/README.md "Traffic light") · [19](vhdl/19_microsd/README.md "microSD card") |
| 7-segment display | [03](vhdl/03_binario_display/README.md "Binary to display") · [06](vhdl/06_contador/README.md "Counter on the display") · [07](vhdl/07_pulsadores/README.md "Manual counter") · [09](vhdl/09_semaforo/README.md "Traffic light") · [11](vhdl/11_uart_rx/README.md "UART: receive") · [12](vhdl/12_adc_oled/README.md "ADC on the OLED") · [13](vhdl/13_flash_spi/README.md "SPI flash") · [16](vhdl/16_psram/README.md "PSRAM test") · [19](vhdl/19_microsd/README.md "microSD card") · [22](vhdl/22_escaner_i2c/README.md "I2C scanner") |
| RGB LED | [08](vhdl/08_rgb_pwm/README.md "RGB LED with PWM") · [09](vhdl/09_semaforo/README.md "Traffic light") |
| UART | [10](vhdl/10_uart_tx/README.md "UART: transmit") · [11](vhdl/11_uart_rx/README.md "UART: receive") · [19](vhdl/19_microsd/README.md "microSD card") · [22](vhdl/22_escaner_i2c/README.md "I2C scanner") |
| OLED | [12](vhdl/12_adc_oled/README.md "ADC on the OLED") · [22](vhdl/22_escaner_i2c/README.md "I2C scanner") |
| ADC | [12](vhdl/12_adc_oled/README.md "ADC on the OLED") · [22](vhdl/22_escaner_i2c/README.md "I2C scanner") |
| SPI flash | [13](vhdl/13_flash_spi/README.md "SPI flash") |
| PSRAM | [16](vhdl/16_psram/README.md "PSRAM test") · [17](vhdl/17_camara_psram/README.md "Camera without tearing") · [18](vhdl/18_bsram_vs_psram/README.md "BSRAM vs PSRAM") · [20](vhdl/20_camara_720p/README.md "720p camera") · [23](vhdl/23_ov7670_color/README.md "OV7670 color camera") · [24](vhdl/24_ov7670_vga/README.md "OV7670 camera at 640×480") |
| microSD | [19](vhdl/19_microsd/README.md "microSD card") |
| HDMI | [14](vhdl/14_hdmi_barras/README.md "HDMI: color bars") · [15](vhdl/15_camara_hdmi/README.md "Camera on the monitor") · [17](vhdl/17_camara_psram/README.md "Camera without tearing") · [18](vhdl/18_bsram_vs_psram/README.md "BSRAM vs PSRAM") · [20](vhdl/20_camara_720p/README.md "720p camera") · [23](vhdl/23_ov7670_color/README.md "OV7670 color camera") · [24](vhdl/24_ov7670_vga/README.md "OV7670 camera at 640×480") |
| OV2640 camera | [15](vhdl/15_camara_hdmi/README.md "Camera on the monitor") · [17](vhdl/17_camara_psram/README.md "Camera without tearing") · [18](vhdl/18_bsram_vs_psram/README.md "BSRAM vs PSRAM") · [20](vhdl/20_camara_720p/README.md "720p camera") |
| OV7670 camera | [23](vhdl/23_ov7670_color/README.md "OV7670 color camera") · [24](vhdl/24_ov7670_vga/README.md "OV7670 camera at 640×480") |
