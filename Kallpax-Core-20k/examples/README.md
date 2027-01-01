# Kallpax Core-20k · Examples

[Español](README.es.md) · [The board](../README.md)

**27 VHDL projects**, from the first gate to a 640×480 camera. They are built and loaded with open-source tools from VS Code.

Install the [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) extension (0.26.0 or later), open an example folder and press **Build and Program**.

26 are tested on the board. 18 (microSD) is checked in simulation and still needs a test with a card.

## Download only these examples

Without the whole repository (about 15 MB). You need [Git](https://git-scm.com/downloads); the commands are the same on Linux and Windows:

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/FPGAeduDesign/development_boards.git ejemplos-kallpax-20k
cd ejemplos-kallpax-20k
git sparse-checkout set Kallpax-Core-20k/examples
```

The examples are in `ejemplos-kallpax-20k/Kallpax-Core-20k/examples/vhdl`. To update them later, run `git pull` in that folder.

## Level 1 · Logic and first timing

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/01_interruptores/README.md"><img src="vhdl/01_interruptores/docs/portada.png" alt="Switches → LEDs"></a><br><b><a href="vhdl/01_interruptores/README.md">01 · Switches → LEDs</a></b><br><sub>Inputs and outputs</sub></td>
<td width="33%" valign="top"><a href="vhdl/02_compuertas/README.md"><img src="vhdl/02_compuertas/docs/portada.png" alt="Logic gates"></a><br><b><a href="vhdl/02_compuertas/README.md">02 · Logic gates</a></b><br><sub>AND, OR, XOR and their inverses</sub></td>
<td width="33%" valign="top"><a href="vhdl/03_binario_oled/README.md"><img src="vhdl/03_binario_oled/docs/portada.png" alt="Binary on the OLED"></a><br><b><a href="vhdl/03_binario_oled/README.md">03 · Binary on the OLED</a></b><br><sub>Binary, hexadecimal and decimal</sub></td>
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
<td width="33%" valign="top"><a href="vhdl/06_contador/README.md"><img src="vhdl/06_contador/docs/portada.png" alt="Counter on the OLED"></a><br><b><a href="vhdl/06_contador/README.md">06 · Counter on the OLED</a></b><br><sub>Decimal digits (BCD)</sub></td>
<td width="33%" valign="top"><a href="vhdl/07_pulsadores/README.md"><img src="vhdl/07_pulsadores/docs/portada.png" alt="Manual counter"></a><br><b><a href="vhdl/07_pulsadores/README.md">07 · Manual counter</a></b><br><sub>Button debouncing</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/08_pwm/README.md"><img src="vhdl/08_pwm/docs/portada.png" alt="Brightness wave with PWM"></a><br><b><a href="vhdl/08_pwm/README.md">08 · Brightness wave with PWM</a></b><br><sub>Variable brightness on 8 LEDs</sub></td>
<td width="33%" valign="top"><a href="vhdl/09_semaforo/README.md"><img src="vhdl/09_semaforo/docs/portada.png" alt="Traffic light"></a><br><b><a href="vhdl/09_semaforo/README.md">09 · Traffic light</a></b><br><sub>State machine</sub></td>
<td width="33%"></td>
</tr>
</table>

## Level 3 · Communication, sound and memories

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/10_uart_tx/README.md"><img src="vhdl/10_uart_tx/docs/portada.png" alt="UART: transmit"></a><br><b><a href="vhdl/10_uart_tx/README.md">10 · UART: transmit</a></b><br><sub>From the FPGA to the PC</sub></td>
<td width="33%" valign="top"><a href="vhdl/11_uart_rx/README.md"><img src="vhdl/11_uart_rx/docs/portada.png" alt="UART: receive"></a><br><b><a href="vhdl/11_uart_rx/README.md">11 · UART: receive</a></b><br><sub>From the PC to the FPGA</sub></td>
<td width="33%" valign="top"><a href="vhdl/12_oled/README.md"><img src="vhdl/12_oled/docs/portada.png" alt="Text on the OLED"></a><br><b><a href="vhdl/12_oled/README.md">12 · Text on the OLED</a></b><br><sub>I2C from scratch</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/13_adc_oled/README.md"><img src="vhdl/13_adc_oled/docs/portada.png" alt="8-channel voltmeter"></a><br><b><a href="vhdl/13_adc_oled/README.md">13 · 8-channel voltmeter</a></b><br><sub>ADC over SPI</sub></td>
<td width="33%" valign="top"><a href="vhdl/14_tono/README.md"><img src="vhdl/14_tono/docs/portada.png" alt="Note keyboard"></a><br><b><a href="vhdl/14_tono/README.md">14 · Note keyboard</a></b><br><sub>Sound over I2S</sub></td>
<td width="33%" valign="top"><a href="vhdl/15_estrellita/README.md"><img src="vhdl/15_estrellita/docs/portada.png" alt="Twinkle, Twinkle"></a><br><b><a href="vhdl/15_estrellita/README.md">15 · Twinkle, Twinkle</a></b><br><sub>A melody from memory</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/16_uart_teclas/README.md"><img src="vhdl/16_uart_teclas/docs/portada.png" alt="Piano from the PC"></a><br><b><a href="vhdl/16_uart_teclas/README.md">16 · Piano from the PC</a></b><br><sub>Both ways over the UART</sub></td>
<td width="33%" valign="top"><a href="vhdl/18_microsd/README.md"><img src="vhdl/18_microsd/docs/portada.png" alt="microSD card"></a><br><b><a href="vhdl/18_microsd/README.md">18 · microSD card</a></b><br><sub>Reading a sector</sub></td>
<td width="33%" valign="top"><a href="vhdl/19_ethernet/README.md"><img src="vhdl/19_ethernet/docs/portada.png" alt="The network chip"></a><br><b><a href="vhdl/19_ethernet/README.md">19 · The network chip</a></b><br><sub>Reading registers over MDIO</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/20_ping/README.md"><img src="vhdl/20_ping/docs/portada.png" alt="Answering a ping"></a><br><b><a href="vhdl/20_ping/README.md">20 · Answering a ping</a></b><br><sub>A board on your network</sub></td>
<td width="33%" valign="top"><a href="vhdl/21_sdram/README.md"><img src="vhdl/21_sdram/docs/portada.png" alt="SDRAM test"></a><br><b><a href="vhdl/21_sdram/README.md">21 · SDRAM test</a></b><br><sub>8 MB inside the chip</sub></td>
<td width="33%" valign="top"><a href="vhdl/22_flash/README.md"><img src="vhdl/22_flash/docs/portada.png" alt="Flash memory"></a><br><b><a href="vhdl/22_flash/README.md">22 · Flash memory</a></b><br><sub>Identify and read over SPI</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/29_vumetro/README.md"><img src="vhdl/29_vumetro/docs/portada.png" alt="Music level meter"></a><br><b><a href="vhdl/29_vumetro/README.md">29 · Music level meter</a></b><br><sub>Audio input</sub></td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

## Level 4 · Video and camera

<table>
<tr>
<td width="33%" valign="top"><a href="vhdl/17_hdmi_barras/README.md"><img src="vhdl/17_hdmi_barras/docs/portada.png" alt="HDMI: color bars"></a><br><b><a href="vhdl/17_hdmi_barras/README.md">17 · HDMI: color bars</a></b><br><sub>Generating video</sub></td>
<td width="33%" valign="top"><a href="vhdl/25_ov7670_gris/README.md"><img src="vhdl/25_ov7670_gris/docs/portada.png" alt="Grayscale camera"></a><br><b><a href="vhdl/25_ov7670_gris/README.md">25 · Grayscale camera</a></b><br><sub>Capturing an OV7670</sub></td>
<td width="33%" valign="top"><a href="vhdl/26_ov7670_color/README.md"><img src="vhdl/26_ov7670_color/docs/portada.png" alt="Color camera"></a><br><b><a href="vhdl/26_ov7670_color/README.md">26 · Color camera</a></b><br><sub>Brightness and color apart</sub></td>
</tr>
<tr>
<td width="33%" valign="top"><a href="vhdl/27_ov7670_sdram/README.md"><img src="vhdl/27_ov7670_sdram/docs/portada.png" alt="Camera at 640×480"></a><br><b><a href="vhdl/27_ov7670_sdram/README.md">27 · Camera at 640×480</a></b><br><sub>Three frames in SDRAM</sub></td>
<td width="33%" valign="top"><a href="vhdl/28_bsram_vs_sdram/README.md"><img src="vhdl/28_bsram_vs_sdram/docs/portada.png" alt="BSRAM versus SDRAM"></a><br><b><a href="vhdl/28_bsram_vs_sdram/README.md">28 · BSRAM versus SDRAM</a></b><br><sub>Comparing memories</sub></td>
<td width="33%"></td>
</tr>
</table>

## Find by peripheral

| Peripheral | Examples |
|---|---|
| LEDs | [01](vhdl/01_interruptores/README.md) [02](vhdl/02_compuertas/README.md) [03](vhdl/03_binario_oled/README.md) [04](vhdl/04_parpadeo/README.md) [05](vhdl/05_barrido/README.md) [06](vhdl/06_contador/README.md) [07](vhdl/07_pulsadores/README.md) [08](vhdl/08_pwm/README.md) [09](vhdl/09_semaforo/README.md) [11](vhdl/11_uart_rx/README.md) [13](vhdl/13_adc_oled/README.md) [14](vhdl/14_tono/README.md) [15](vhdl/15_estrellita/README.md) [16](vhdl/16_uart_teclas/README.md) [18](vhdl/18_microsd/README.md) [19](vhdl/19_ethernet/README.md) [20](vhdl/20_ping/README.md) [21](vhdl/21_sdram/README.md) [22](vhdl/22_flash/README.md) [29](vhdl/29_vumetro/README.md) |
| Switches | [01](vhdl/01_interruptores/README.md) [02](vhdl/02_compuertas/README.md) [03](vhdl/03_binario_oled/README.md) [06](vhdl/06_contador/README.md) [13](vhdl/13_adc_oled/README.md) [14](vhdl/14_tono/README.md) [25](vhdl/25_ov7670_gris/README.md) [26](vhdl/26_ov7670_color/README.md) [27](vhdl/27_ov7670_sdram/README.md) [28](vhdl/28_bsram_vs_sdram/README.md) [29](vhdl/29_vumetro/README.md) |
| Buttons | [06](vhdl/06_contador/README.md) [07](vhdl/07_pulsadores/README.md) [09](vhdl/09_semaforo/README.md) [18](vhdl/18_microsd/README.md) [22](vhdl/22_flash/README.md) |
| OLED display | [03](vhdl/03_binario_oled/README.md) [06](vhdl/06_contador/README.md) [09](vhdl/09_semaforo/README.md) [12](vhdl/12_oled/README.md) [13](vhdl/13_adc_oled/README.md) [18](vhdl/18_microsd/README.md) [19](vhdl/19_ethernet/README.md) [20](vhdl/20_ping/README.md) [21](vhdl/21_sdram/README.md) [22](vhdl/22_flash/README.md) |
| UART | [10](vhdl/10_uart_tx/README.md) [11](vhdl/11_uart_rx/README.md) [15](vhdl/15_estrellita/README.md) [16](vhdl/16_uart_teclas/README.md) [20](vhdl/20_ping/README.md) [21](vhdl/21_sdram/README.md) [22](vhdl/22_flash/README.md) [29](vhdl/29_vumetro/README.md) |
| ADC | [13](vhdl/13_adc_oled/README.md) |
| Audio output | [14](vhdl/14_tono/README.md) [15](vhdl/15_estrellita/README.md) [16](vhdl/16_uart_teclas/README.md) [29](vhdl/29_vumetro/README.md) |
| Audio input | [29](vhdl/29_vumetro/README.md) |
| microSD | [18](vhdl/18_microsd/README.md) |
| Ethernet | [19](vhdl/19_ethernet/README.md) [20](vhdl/20_ping/README.md) |
| SDRAM | [21](vhdl/21_sdram/README.md) [27](vhdl/27_ov7670_sdram/README.md) [28](vhdl/28_bsram_vs_sdram/README.md) |
| SPI flash | [22](vhdl/22_flash/README.md) |
| HDMI | [17](vhdl/17_hdmi_barras/README.md) [25](vhdl/25_ov7670_gris/README.md) [26](vhdl/26_ov7670_color/README.md) [27](vhdl/27_ov7670_sdram/README.md) [28](vhdl/28_bsram_vs_sdram/README.md) |
| OV7670 camera | [25](vhdl/25_ov7670_gris/README.md) [26](vhdl/26_ov7670_color/README.md) [27](vhdl/27_ov7670_sdram/README.md) [28](vhdl/28_bsram_vs_sdram/README.md) |

Numbers 23 and 24 are reserved.
