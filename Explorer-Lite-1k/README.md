# Explorer Lite-1k

[Español](README.es.md) · [All boards](../README.en.md)

The entry board of the Explorer series, with a **Gowin GW1NZ-1** FPGA, for first steps in digital design. All with **open-source tools**, without leaving VS Code.

![Board parts](docs/img/map.png)

## Start in 3 steps

1. Install the extension **[FPGAeduDesign HDL Workbench](https://marketplace.visualstudio.com/items?itemName=fpgaedudesign.fpgaedudesign)** from the VS Code Marketplace and, from it, the tools.
2. Connect the USB-C marked **JTAG**.
3. Open an example folder and press **Build and Program**.

## Examples

18 VHDL projects in three levels, tested on the board, each with its simulation and diagrams.

<table>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/14_lcd_i2c/README.md"><img src="examples/vhdl/14_lcd_i2c/docs/portada.png" alt="LCD over I2C"><br><b>LCD over I2C</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/13_oled/README.md"><img src="examples/vhdl/13_oled/docs/portada.png" alt="Text on OLED"><br><b>Text on OLED</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/09_semaforo/README.md"><img src="examples/vhdl/09_semaforo/docs/portada.png" alt="Traffic light"><br><b>Traffic light</b></a></td>
</tr>
<tr>
<td align="center" width="33%"><a href="examples/vhdl/06_contador/README.md"><img src="examples/vhdl/06_contador/docs/portada.png" alt="Counter"><br><b>Counter</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/08_rgb_pwm/README.md"><img src="examples/vhdl/08_rgb_pwm/docs/portada.png" alt="RGB LED"><br><b>RGB LED</b></a></td>
<td align="center" width="33%"><a href="examples/vhdl/11_uart_rx/README.md"><img src="examples/vhdl/11_uart_rx/docs/portada.png" alt="UART"><br><b>UART</b></a></td>
</tr>
</table>

**[See all 18 examples →](examples/README.md)** · [Prebuilt bitstreams](prebuilt/README.md)

**Verilog** and **SystemVerilog** examples are in development.

## Peripherals and pins

| Peripheral | Detail | FPGA pins | Examples |
|---|---|---|---|
| Clock | 27 MHz | 47 | — |
| 4 LEDs | active high | 24 23 22 21 | [01](examples/vhdl/01_interruptores/README.md) [02](examples/vhdl/02_compuertas/README.md) [04](examples/vhdl/04_parpadeo/README.md) [05](examples/vhdl/05_barrido/README.md) |
| 4 DIP switches | active high | 20 19 18 17 | [01](examples/vhdl/01_interruptores/README.md) [02](examples/vhdl/02_compuertas/README.md) [03](examples/vhdl/03_binario_display/README.md) [06](examples/vhdl/06_contador/README.md) |
| 2 buttons | SW1, SW2 | 13 44 | [06](examples/vhdl/06_contador/README.md) [07](examples/vhdl/07_pulsadores/README.md) [08](examples/vhdl/08_rgb_pwm/README.md) [09](examples/vhdl/09_semaforo/README.md) |
| 4-digit display | multiplexed | segments 34 32 30 29 28 33 31 27 · digits 24 23 22 21 | [03](examples/vhdl/03_binario_display/README.md) [06](examples/vhdl/06_contador/README.md) [07](examples/vhdl/07_pulsadores/README.md) [09](examples/vhdl/09_semaforo/README.md) [11](examples/vhdl/11_uart_rx/README.md) [17](examples/vhdl/17_distancia/README.md) |
| RGB LED | R, G, B | 9 11 10 | [08](examples/vhdl/08_rgb_pwm/README.md) [09](examples/vhdl/09_semaforo/README.md) |
| UART | CH340, 115200 | TX 10 · RX 11 | [10](examples/vhdl/10_uart_tx/README.md) [11](examples/vhdl/11_uart_rx/README.md) [12](examples/vhdl/12_escaner_i2c/README.md) |
| I2C | OLED SSD1306, LCD | SCL 28 · SDA 27 | [12](examples/vhdl/12_escaner_i2c/README.md) [13](examples/vhdl/13_oled/README.md) [14](examples/vhdl/14_lcd_i2c/README.md) [16](examples/vhdl/16_oled_sh1106/README.md) [18](examples/vhdl/18_distancia_oled/README.md) |
| 4×4 keypad (external) | on the LCD header | rows 43 42 41 40 · columns 39 38 35 34 | [15](examples/vhdl/15_teclado/README.md) |
| HC-SR04 sensor (external) | on the LCD header | Vcc 40 · Trig 41 · Echo 42 · GND 43 | [17](examples/vhdl/17_distancia/README.md) [18](examples/vhdl/18_distancia_oled/README.md) |
| Parallel LCD | HD44780 | RS 31 · RW 32 · E 33 · D 34 35 38 39 40 41 42 43 | — |
| PSRAM | 8 MB, optional | CS 42 · SCK 6 · SIO 40 39 38 41 | — |

> [!WARNING]
> Several pins are shared: the LEDs with the display digits; the green and blue RGB channels with the UART; two display segments with I2C; and the LCD header with the display and the PSRAM. **Pins are not 5 V tolerant.**

## User manual

<a href="docs/UserManualExplorerLite1k.pdf"><img src="docs/img/manual.png" alt="Manual pages"></a>

**[Open the manual (PDF, v1.5, in Spanish)](docs/UserManualExplorerLite1k.pdf)**: schematics, location of each peripheral and pin assignment.

## Specifications

| Resource | Value |
|---|---|
| Logic | 1 152 LUT4 · 864 FF |
| Block RAM | 72 Kbit |
| User flash | 64 Kbit |
| PLL | 1 |
| Clock | 27 MHz |
| Programmer | On-board BL702, over USB-C |

Device: `GW1NZ-LV1QN48C6/I5`.
