# Kallpax Core-20k · Ready-to-load bitstreams

[Español](README.es.md) · [The board](../README.md)

The 27 [examples](../examples/README.md) already built, to try the board without installing every tool.

| File | What it does | Code |
|---|---|---|
| [`01_interruptores.fs`](01_interruptores.fs) | SW1 to SW8 light LD1 to LD8 | [code](../examples/vhdl/01_interruptores/README.md) |
| [`02_compuertas.fs`](02_compuertas.fs) | Eight gates of SW1 and SW2, one per LED | [code](../examples/vhdl/02_compuertas/README.md) |
| [`03_binario_oled.fs`](03_binario_oled.fs) | The switches in binary, hexadecimal and decimal on the OLED | [code](../examples/vhdl/03_binario_oled/README.md) |
| [`04_parpadeo.fs`](04_parpadeo.fs) | LD1 blinks once per second | [code](../examples/vhdl/04_parpadeo/README.md) |
| [`05_barrido.fs`](05_barrido.fs) | The 8 LEDs fill both ways | [code](../examples/vhdl/05_barrido/README.md) |
| [`06_contador.fs`](06_contador.fs) | Counts 0000–9999 on the OLED; SW1 reverses, S3 resets | [code](../examples/vhdl/06_contador/README.md) |
| [`07_pulsadores.fs`](07_pulsadores.fs) | S1 adds, S2 subtracts, S3 resets; the count on the LEDs | [code](../examples/vhdl/07_pulsadores/README.md) |
| [`08_pwm.fs`](08_pwm.fs) | A wave of brightness runs along the LEDs | [code](../examples/vhdl/08_pwm/README.md) |
| [`09_semaforo.fs`](09_semaforo.fs) | Traffic light on LEDs and OLED; S1 is the pedestrian | [code](../examples/vhdl/09_semaforo/README.md) |
| [`10_uart_tx.fs`](10_uart_tx.fs) | Sends a greeting every second at 115200 | [code](../examples/vhdl/10_uart_tx/README.md) |
| [`11_uart_rx.fs`](11_uart_rx.fs) | UART echo; the ASCII code on the LEDs | [code](../examples/vhdl/11_uart_rx/README.md) |
| [`12_oled.fs`](12_oled.fs) | Text on the on-board OLED | [code](../examples/vhdl/12_oled/README.md) |
| [`13_adc_oled.fs`](13_adc_oled.fs) | 8-channel voltmeter on the OLED; SW1 to SW8 select them | [code](../examples/vhdl/13_adc_oled/README.md) |
| [`14_tono.fs`](14_tono.fs) | SW1 to SW8 play notes on the speaker | [code](../examples/vhdl/14_tono/README.md) |
| [`15_estrellita.fs`](15_estrellita.fs) | Plays “Twinkle, Twinkle” on the speaker and sends it to the PC | [code](../examples/vhdl/15_estrellita/README.md) |
| [`16_uart_teclas.fs`](16_uart_teclas.fs) | PC keys 1 to 8 play notes | [code](../examples/vhdl/16_uart_teclas/README.md) |
| [`17_hdmi_barras.fs`](17_hdmi_barras.fs) | Eight color bars over HDMI | [code](../examples/vhdl/17_hdmi_barras/README.md) |
| [`18_microsd.fs`](18_microsd.fs) | Reads sector 0 of a microSD and sums it up on the OLED | [code](../examples/vhdl/18_microsd/README.md) |
| [`19_ethernet.fs`](19_ethernet.fs) | Identifies the network chip and shows the link state | [code](../examples/vhdl/19_ethernet/README.md) |
| [`20_ping.fs`](20_ping.fs) | Answers ping at 192.168.100.50 | [code](../examples/vhdl/20_ping/README.md) |
| [`21_sdram.fs`](21_sdram.fs) | Tests the 8 MB of SDRAM forever | [code](../examples/vhdl/21_sdram/README.md) |
| [`22_flash.fs`](22_flash.fs) | Identifies the flash and shows its first bytes | [code](../examples/vhdl/22_flash/README.md) |
| [`25_ov7670_gris.fs`](25_ov7670_gris.fs) | OV7670 camera in grayscale over HDMI; SW2 filters noise | [code](../examples/vhdl/25_ov7670_gris/README.md) |
| [`26_ov7670_color.fs`](26_ov7670_color.fs) | OV7670 camera in color over HDMI; SW1 gray, SW2 filter | [code](../examples/vhdl/26_ov7670_color/README.md) |
| [`27_ov7670_sdram.fs`](27_ov7670_sdram.fs) | OV7670 camera at 640×480 with the SDRAM; SW3 freezes | [code](../examples/vhdl/27_ov7670_sdram/README.md) |
| [`28_bsram_vs_sdram.fs`](28_bsram_vs_sdram.fs) | Split screen: BSRAM on the left, SDRAM on the right | [code](../examples/vhdl/28_bsram_vs_sdram/README.md) |
| [`29_vumetro.fs`](29_vumetro.fs) | Music from the jack on the LEDs, the speaker and the PC | [code](../examples/vhdl/29_vumetro/README.md) |

## How to load them

Connect the USB-C cable and, with [openFPGALoader](https://github.com/trabucayre/openFPGALoader):

```bash
openFPGALoader -c ft2232 04_parpadeo.fs
```

It loads to SRAM: after a power cycle the design stored in flash comes back.

26 are tested on the board. 18 (microSD) is checked in simulation and still needs a test with a card.
