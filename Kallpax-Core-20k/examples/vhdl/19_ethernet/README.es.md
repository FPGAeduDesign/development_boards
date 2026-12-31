# 19 · El chip de red

[English](README.md) · [← 18](../18_microsd/README.es.md) · [Todos los ejemplos](../../README.es.md) · [20 →](../20_ping/README.es.md)

<img src="docs/portada.png" width="600" alt="El chip de red">

**Nivel 3** · VHDL · usa el chip Ethernet LAN8742A, la OLED y los LEDs

## Qué verás en tu placa

La **OLED** muestra si el chip de red responde, su dirección, su identificador (`0007 C131`) y si hay enlace. **LD1**: chip hallado; **LD2**: hay enlace. Conecta y desconecta el cable para ver el cambio.

## Qué aprendes

- Usar el bus de gestión de Ethernet (MDIO).
- Buscar un dispositivo entre 32 direcciones.

## Qué necesitas

- Cable de red hacia un router, un switch o una PC.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> `rmii_tx_en` y `rmii_txd` deben quedar en 0 si no transmites. Sin conectar, el chip envía basura y el enlace se cae.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2c.vhd`](src/i2c.vhd) · [`mdio.vhd`](src/mdio.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`phy.vhd`](src/phy.vhd) · [`placa.vhd`](src/placa.vhd) · [`ethernet.vhd`](src/ethernet.vhd).

## Máquinas de estados

`phy.vhd` · `paso`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_phy_paso-oscuro.png">
  <img src="docs/fsm_phy_paso.png" alt="Máquina de estados phy.paso">
</picture>

[SVG](docs/fsm_phy_paso.svg)

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Enciende LD3 si el enlace es de 100 Mb.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `rmii_mdc` | Ethernet LAN8742A | 59 |
| `rmii_mdio` | Ethernet LAN8742A | 60 |
| `rmii_tx_en` | Ethernet LAN8742A | 57 |
| `rmii_txd[0..1]` | Ethernet LAN8742A | 56 54 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
