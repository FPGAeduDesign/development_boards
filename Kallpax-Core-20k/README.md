# Kallpax Core-20k

[Español](README.es.md) · [All boards](../README.en.md)

A board with a **Gowin GW2AR-18** FPGA for video, audio, networking and full-system projects. All with **open-source software**, without leaving VS Code.

![Parts of the board](docs/img/map.png)

## Get started in 3 steps

1. Install the **[FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign)** extension 0.26.0 or later from the VS Code Marketplace and, from it, the tools.
2. Connect the USB-C cable.
3. Open an example folder and press **Build and Program**.

## Examples

27 VHDL projects, in four levels, each with its diagrams. 26 are tested on the board. 18 (microSD) is checked in simulation and still needs a test with a card.

<table>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/28_bsram_vs_sdram/README.md"><img src="examples/vhdl/28_bsram_vs_sdram/docs/portada.png" alt="BSRAM versus SDRAM"><br><b>BSRAM versus SDRAM</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/17_hdmi_barras/README.md"><img src="examples/vhdl/17_hdmi_barras/docs/portada.png" alt="HDMI: color bars"><br><b>HDMI: color bars</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/20_ping/README.md"><img src="examples/vhdl/20_ping/docs/portada.png" alt="Answering a ping"><br><b>Answering a ping</b></a></td>
</tr>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/13_adc_oled/README.md"><img src="examples/vhdl/13_adc_oled/docs/portada.png" alt="8-channel voltmeter"><br><b>8-channel voltmeter</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/15_estrellita/README.md"><img src="examples/vhdl/15_estrellita/docs/portada.png" alt="Twinkle, Twinkle"><br><b>Twinkle, Twinkle</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/09_semaforo/README.md"><img src="examples/vhdl/09_semaforo/docs/portada.png" alt="Traffic light"><br><b>Traffic light</b></a></td>
</tr>
</table>

**[See all 27 examples →](examples/README.md)** · [Ready-to-load bitstreams](prebuilt/README.md)

## Peripherals and pins

| Peripheral | Detail | FPGA pins | Examples |
|---|---|---|---|
| Clock | 100 MHz | 6 | — |
| 8 LEDs | LD1 to LD8, active high | 9 11 15 24 26 28 30 33 | [01](examples/vhdl/01_interruptores/README.md) [02](examples/vhdl/02_compuertas/README.md) [03](examples/vhdl/03_binario_oled/README.md) [04](examples/vhdl/04_parpadeo/README.md) [05](examples/vhdl/05_barrido/README.md) [06](examples/vhdl/06_contador/README.md) [07](examples/vhdl/07_pulsadores/README.md) [08](examples/vhdl/08_pwm/README.md) [09](examples/vhdl/09_semaforo/README.md) [11](examples/vhdl/11_uart_rx/README.md) [13](examples/vhdl/13_adc_oled/README.md) [14](examples/vhdl/14_tono/README.md) [15](examples/vhdl/15_estrellita/README.md) [16](examples/vhdl/16_uart_teclas/README.md) [18](examples/vhdl/18_microsd/README.md) [19](examples/vhdl/19_ethernet/README.md) [20](examples/vhdl/20_ping/README.md) [21](examples/vhdl/21_sdram/README.md) [22](examples/vhdl/22_flash/README.md) [29](examples/vhdl/29_vumetro/README.md) |
| 8 switches | SW1 to SW8, active high | 7 10 12 23 25 27 29 32 | [01](examples/vhdl/01_interruptores/README.md) [02](examples/vhdl/02_compuertas/README.md) [03](examples/vhdl/03_binario_oled/README.md) [06](examples/vhdl/06_contador/README.md) [13](examples/vhdl/13_adc_oled/README.md) [14](examples/vhdl/14_tono/README.md) [25](examples/vhdl/25_ov7670_gris/README.md) [26](examples/vhdl/26_ov7670_color/README.md) [27](examples/vhdl/27_ov7670_sdram/README.md) [28](examples/vhdl/28_bsram_vs_sdram/README.md) [29](examples/vhdl/29_vumetro/README.md) |
| 3 buttons | S1 to S3; S3 is shared with the microSD | 34 35 38 | [06](examples/vhdl/06_contador/README.md) [07](examples/vhdl/07_pulsadores/README.md) [09](examples/vhdl/09_semaforo/README.md) [18](examples/vhdl/18_microsd/README.md) [22](examples/vhdl/22_flash/README.md) |
| OLED | SSD1306 128×64, I2C (0x3C) | SCL 43 · SDA 44 | [03](examples/vhdl/03_binario_oled/README.md) [06](examples/vhdl/06_contador/README.md) [09](examples/vhdl/09_semaforo/README.md) [12](examples/vhdl/12_oled/README.md) [13](examples/vhdl/13_adc_oled/README.md) [18](examples/vhdl/18_microsd/README.md) [19](examples/vhdl/19_ethernet/README.md) [20](examples/vhdl/20_ping/README.md) [21](examples/vhdl/21_sdram/README.md) [22](examples/vhdl/22_flash/README.md) |
| UART | second serial port of the USB-C, up to 1.5 Mbps | TX 4 · RX 3 | [10](examples/vhdl/10_uart_tx/README.md) [11](examples/vhdl/11_uart_rx/README.md) [15](examples/vhdl/15_estrellita/README.md) [16](examples/vhdl/16_uart_teclas/README.md) [20](examples/vhdl/20_ping/README.md) [21](examples/vhdl/21_sdram/README.md) [22](examples/vhdl/22_flash/README.md) [29](examples/vhdl/29_vumetro/README.md) |
| ADC | MCP3208, 8 channels, 12 bits, 0 to 3.3 V | CS 64 · MOSI 65 · MISO 66 · CLK 67 | [13](examples/vhdl/13_adc_oled/README.md) |
| Audio output | MAX98357A (I2S), for a speaker | BCLK 46 · LRCLK 45 · DIN 47 · SD_MODE 48 | [14](examples/vhdl/14_tono/README.md) [15](examples/vhdl/15_estrellita/README.md) [16](examples/vhdl/16_uart_teclas/README.md) [29](examples/vhdl/29_vumetro/README.md) |
| Audio input | PCM1808 (I2S), 3.5 mm jack | SCKI 51 · BCK 50 · LRCK 52 · DOUT 49 | [29](examples/vhdl/29_vumetro/README.md) |
| microSD | SPI | CS 41 · MOSI 40 · CLK 39 · MISO 38 | [18](examples/vhdl/18_microsd/README.md) |
| Ethernet | LAN8742A, 10/100 (RMII) | REFCLK 58 · TXEN 57 · TXD 56 54 · RXD 62 63 · CRS_DV 61 · MDC 59 · MDIO 60 | [19](examples/vhdl/19_ethernet/README.md) [20](examples/vhdl/20_ping/README.md) |
| HDMI | output, 4 differential pairs (P/N) | CK 134/133 · D0 136/135 · D1 138/137 · D2 140/139 | [17](examples/vhdl/17_hdmi_barras/README.md) [25](examples/vhdl/25_ov7670_gris/README.md) [26](examples/vhdl/26_ov7670_color/README.md) [27](examples/vhdl/27_ov7670_sdram/README.md) [28](examples/vhdl/28_bsram_vs_sdram/README.md) |
| Camera | DVP, flat 24-pin connector | D2–D9 121 119 118 120 122 124 125 128 · PCLK 123 · XCLK 126 · HREF 129 · VSYNC 130 · SCL 131 · SDA 132 | [25](examples/vhdl/25_ov7670_gris/README.md) [26](examples/vhdl/26_ov7670_color/README.md) [27](examples/vhdl/27_ov7670_sdram/README.md) [28](examples/vhdl/28_bsram_vs_sdram/README.md) |
| SDRAM | 8 MB, inside the chip | internal | [21](examples/vhdl/21_sdram/README.md) [27](examples/vhdl/27_ov7670_sdram/README.md) [28](examples/vhdl/28_bsram_vs_sdram/README.md) |
| SPI flash | 8 MB, stores the design | CLK 93 · CS 94 · MOSI 95 · MISO 96 | [22](examples/vhdl/22_flash/README.md) |
| GPIO | 32 on a 2×20 header | see the manual | — |

Every pin is in the [base constraints file](hardware/kallpax_core_20k.cst).

> [!WARNING]
> **S3** shares its pin with the microSD: do not press it with a card inserted. **The pins are not 5 V tolerant.**

## User manual

<a href="docs/Manual_Kallpax_Core-20k_v1.3_es.pdf"><img src="docs/img/manual.png" alt="Manual pages"></a>

**[Open the manual (PDF, v1.3, in Spanish)](docs/Manual_Kallpax_Core-20k_v1.3_es.pdf)**: schematics and pin assignment of each peripheral.

## Specifications

| Resource | Value |
|---|---|
| Logic | 20 736 LUT4 · 15 552 FF |
| Block RAM | 828 Kbit |
| SDRAM | 8 MB in the same package |
| 18×18 multipliers | 48 |
| PLL | 4 |
| Clock | 100 MHz |
| Programmer | On-board CH32V203: JTAG and UART over USB-C |

Device: `GW2AR-LV18EQ144C8/I7`.
