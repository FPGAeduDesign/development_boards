# 20 · Answering a ping

[Español](README.es.md) · [← 19](../19_ethernet/README.md) · [All examples](../../README.md) · [21 →](../21_sdram/README.md)

<img src="docs/portada.png" width="600" alt="Answering a ping">

**Level 3** · VHDL · uses Ethernet, the OLED, the UART and the LEDs

## What you will see on your board

The board answers pings at **192.168.100.50**. The **OLED** counts frames, ARP requests and pings. The LEDs show the answered pings, in binary.

## What you learn

- Receiving and sending Ethernet frames, with their CRC.
- Answering the ARP and ICMP protocols.

## What you need

- Network cable between the board and the PC (or the router).

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).
4. Put the PC network card on the same network: for example, IP `192.168.100.1` and mask `255.255.255.0`.
5. In a terminal, type `ping 192.168.100.50`.

The design works only at 100 Mb and with short pings, like the default ones.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`ajusta.vhd`](src/ajusta.vhd) · [`contador.vhd`](src/contador.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`mdio.vhd`](src/mdio.vhd) · [`memoria.vhd`](src/memoria.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`recibe.vhd`](src/recibe.vhd) · [`responde.vhd`](src/responde.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`ping.vhd`](src/ping.vhd).

## State machines

`recibe.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_recibe_estado-oscuro.png">
  <img src="docs/fsm_recibe_estado.png" alt="State machine recibe.estado">
</picture>

[SVG](docs/fsm_recibe_estado.svg)

`responde.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_responde_estado-oscuro.png">
  <img src="docs/fsm_responde_estado.png" alt="State machine responde.estado">
</picture>

[SVG](docs/fsm_responde_estado.svg)

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Change the IP address in `placa.vhd` (and the text in `pantalla.vhd`).

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `rmii_refclk` | LAN8742A Ethernet | 58 |
| `rmii_crs_dv` | LAN8742A Ethernet | 61 |
| `rmii_rxd[0..1]` | LAN8742A Ethernet | 62 63 |
| `rmii_tx_en` | LAN8742A Ethernet | 57 |
| `rmii_txd[0..1]` | LAN8742A Ethernet | 56 54 |
| `rmii_mdc` | LAN8742A Ethernet | 59 |
| `rmii_mdio` | LAN8742A Ethernet | 60 |
| `rx` | UART, from the PC | 3 |
| `tx` | UART, to the PC | 4 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
