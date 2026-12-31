# 19 · The network chip

[Español](README.es.md) · [← 18](../18_microsd/README.md) · [All examples](../../README.md) · [20 →](../20_ping/README.md)

<img src="docs/portada.png" width="600" alt="The network chip">

**Level 3** · VHDL · uses the LAN8742A Ethernet chip, the OLED and the LEDs

## What you will see on your board

The **OLED** shows (in Spanish) whether the network chip answers, its address, its identifier (`0007 C131`) and whether there is a link. **LD1**: chip found; **LD2**: link up. Plug and unplug the cable to see the change.

## What you learn

- Using the Ethernet management bus (MDIO).
- Finding a device among 32 addresses.

## What you need

- Network cable to a router, a switch or a PC.

## How to use it

1. Open this folder in VS Code with [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 or later.
2. Connect the USB-C cable.
3. Press **Build and Program** (loads to SRAM).

> [!WARNING]
> Keep `rmii_tx_en` and `rmii_txd` at 0 if you do not transmit. Left unconnected, the chip sends garbage and the link drops.

## In the simulation

![Testbench waveforms](docs/ondas.png)

## How it is built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structural diagram">
</picture>

[Open full size (SVG)](docs/estructura.svg)

Files: [`i2c.vhd`](src/i2c.vhd) · [`mdio.vhd`](src/mdio.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`phy.vhd`](src/phy.vhd) · [`placa.vhd`](src/placa.vhd) · [`ethernet.vhd`](src/ethernet.vhd).

## State machines

`phy.vhd` · `paso`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_phy_paso-oscuro.png">
  <img src="docs/fsm_phy_paso.png" alt="State machine phy.paso">
</picture>

[SVG](docs/fsm_phy_paso.svg)

Repeated from other examples: `oled.vhd` in [example 12](../12_oled/README.md).

## Try it

Light LD3 when the link is 100 Mb.

<details><summary><b>How it works, in figures (in Spanish)</b></summary>

<img src="docs/preview.png" width="620" alt="Figures">

</details>

<details><summary><b>Pins</b></summary>

| Signal | On the board | Pin |
|---|---|---|
| `clk` | 100 MHz clock | 6 |
| `rmii_mdc` | LAN8742A Ethernet | 59 |
| `rmii_mdio` | LAN8742A Ethernet | 60 |
| `rmii_tx_en` | LAN8742A Ethernet | 57 |
| `rmii_txd[0..1]` | LAN8742A Ethernet | 56 54 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 to LD8 | 9 11 15 24 26 28 30 33 |

All signals are 3.3 V.

</details>
