# Explorer Edge-9k

[Español](README.es.md) · [All boards](../README.en.md)

A board to learn digital design with a **Gowin GW1NR-9** FPGA: from lighting an LED to showing a camera image on a monitor. All with **open-source tools**, without leaving VS Code.

![Board parts](docs/img/map.png)

## Start in 3 steps

1. Install the extension **[FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign)** from the VS Code Marketplace and, from it, the tools.
2. Connect the board over USB-C.
3. Open an example folder and press **Build and Program**.

## Examples

21 VHDL projects in four levels, each with its simulation and diagrams.

<table>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/14_hdmi_barras/README.md"><img src="examples/vhdl/14_hdmi_barras/docs/portada.png" alt="HDMI color bars"><br><b>HDMI color bars</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/20_camara_720p/README.md"><img src="examples/vhdl/20_camara_720p/docs/portada.png" alt="Camera at 720p"><br><b>Camera at 720p</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/19_microsd/README.md"><img src="examples/vhdl/19_microsd/docs/portada.png" alt="microSD card"><br><b>microSD card</b></a></td>
</tr>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/09_semaforo/README.md"><img src="examples/vhdl/09_semaforo/docs/portada.png" alt="Traffic light"><br><b>Traffic light</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/12_adc_oled/README.md"><img src="examples/vhdl/12_adc_oled/docs/portada.png" alt="ADC on OLED"><br><b>ADC on OLED</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/06_contador/README.md"><img src="examples/vhdl/06_contador/docs/portada.png" alt="Counter"><br><b>Counter</b></a></td>
</tr>
</table>

**[See all 23 examples →](examples/README.md)** · [Ready-to-load bitstreams](prebuilt/README.md)

**Verilog** and **SystemVerilog** examples are in development.

## Peripherals and pins

| Peripheral | Detail | FPGA pins | Examples |
|---|---|---|---|
| Clock | 27 MHz | 52 | — |
| 8 LEDs | active high | 47 53 49 48 50 51 54 55 | [01](examples/vhdl/01_interruptores/README.md) [02](examples/vhdl/02_compuertas/README.md) [04](examples/vhdl/04_parpadeo/README.md) [05](examples/vhdl/05_barrido/README.md) [16](examples/vhdl/16_psram/README.md) |
| 4 DIP switches | active high | 11 13 14 15 | [01](examples/vhdl/01_interruptores/README.md) [02](examples/vhdl/02_compuertas/README.md) [03](examples/vhdl/03_binario_display/README.md) [06](examples/vhdl/06_contador/README.md) [13](examples/vhdl/13_flash_spi/README.md) [15](examples/vhdl/15_camara_hdmi/README.md) [16](examples/vhdl/16_psram/README.md) [17](examples/vhdl/17_camara_psram/README.md) [18](examples/vhdl/18_bsram_vs_psram/README.md) [19](examples/vhdl/19_microsd/README.md) [20](examples/vhdl/20_camara_720p/README.md) [23](examples/vhdl/23_ov7670_color/README.md) [24](examples/vhdl/24_ov7670_vga/README.md) |
| 2 buttons | SW1, SW2 | 49 48 | [06](examples/vhdl/06_contador/README.md) [07](examples/vhdl/07_pulsadores/README.md) [08](examples/vhdl/08_rgb_pwm/README.md) [09](examples/vhdl/09_semaforo/README.md) [19](examples/vhdl/19_microsd/README.md) |
| 4-digit display | multiplexed | segments 84 82 80 77 76 83 81 79 · digits 85 86 3 4 | [03](examples/vhdl/03_binario_display/README.md) [06](examples/vhdl/06_contador/README.md) [07](examples/vhdl/07_pulsadores/README.md) [09](examples/vhdl/09_semaforo/README.md) [11](examples/vhdl/11_uart_rx/README.md) [12](examples/vhdl/12_adc_oled/README.md) [13](examples/vhdl/13_flash_spi/README.md) [16](examples/vhdl/16_psram/README.md) [19](examples/vhdl/19_microsd/README.md) [22](examples/vhdl/22_escaner_i2c/README.md) |
| RGB LED | R, G, B | 16 18 17 | [08](examples/vhdl/08_rgb_pwm/README.md) [09](examples/vhdl/09_semaforo/README.md) |
| UART | 115200 | TX 51 · RX 50 | [10](examples/vhdl/10_uart_tx/README.md) [11](examples/vhdl/11_uart_rx/README.md) |
| OLED I2C | SSD1306 | SCL 55 · SDA 54 | [12](examples/vhdl/12_adc_oled/README.md) [22](examples/vhdl/22_escaner_i2c/README.md) |
| ADC | ADS1115, 4 channels | SCL 57 · SDA 56 | [12](examples/vhdl/12_adc_oled/README.md) [22](examples/vhdl/22_escaner_i2c/README.md) |
| Flash SPI | 4 MB | CS 60 · MOSI 61 · MISO 62 · CLK 59 | [13](examples/vhdl/13_flash_spi/README.md) |
| PSRAM | inside the FPGA | — | [16](examples/vhdl/16_psram/README.md) [17](examples/vhdl/17_camara_psram/README.md) [18](examples/vhdl/18_bsram_vs_psram/README.md) [20](examples/vhdl/20_camara_720p/README.md) [23](examples/vhdl/23_ov7670_color/README.md) [24](examples/vhdl/24_ov7670_vga/README.md) |
| microSD | SPI mode | CS 42 · MOSI 41 · CLK 40 · MISO 39 | [19](examples/vhdl/19_microsd/README.md) |
| HDMI | output | 69/68 71/70 73/72 75/74 | [14](examples/vhdl/14_hdmi_barras/README.md) [15](examples/vhdl/15_camara_hdmi/README.md) [17](examples/vhdl/17_camara_psram/README.md) [18](examples/vhdl/18_bsram_vs_psram/README.md) [20](examples/vhdl/20_camara_720p/README.md) [23](examples/vhdl/23_ov7670_color/README.md) [24](examples/vhdl/24_ov7670_vga/README.md) |
| Camera | OV2640 / OV7670 (DVP) | 19 to 38 | [15](examples/vhdl/15_camara_hdmi/README.md) [17](examples/vhdl/17_camara_psram/README.md) [18](examples/vhdl/18_bsram_vs_psram/README.md) [20](examples/vhdl/20_camara_720p/README.md) [23](examples/vhdl/23_ov7670_color/README.md) [24](examples/vhdl/24_ov7670_vga/README.md) |

> [!WARNING]
> **V1.0.** Some pins are shared. Do not press SW1 or SW2 if your design drives LD3 or LD4. LD5 and LD6 share the UART; LD7 and LD8 the OLED I2C. The on-board programmer carries data from the FPGA to the PC but not back: receiving needs a 3.3 V USB-serial module.

## User manual

<a href="docs/Manual_Explorer_Edge-9k_v1.4_es.pdf"><img src="docs/img/manual.png" alt="Manual pages"></a>

**[Open the manual (PDF, v1.4, in Spanish)](docs/Manual_Explorer_Edge-9k_v1.4_es.pdf)**: schematics, location of each peripheral and pin assignment.

## Specifications

| Resource | Value |
|---|---|
| Logic | 8 640 LUT4 · 6 480 FF |
| Block RAM | 468 Kbit |
| PSRAM | 64 Mbit in the same package |
| 18×18 multipliers | 20 |
| PLL | 2 |
| Programmer | On-board BL702, over USB-C |

Device: `GW1NR-LV9QN88PC6/I5`.
