# 20 · Responder a un ping

[English](README.md) · [← 19](../19_ethernet/README.es.md) · [Todos los ejemplos](../../README.es.md) · [21 →](../21_sdram/README.es.md)

<img src="docs/portada.png" width="600" alt="Responder a un ping">

**Nivel 3** · VHDL · usa Ethernet, la OLED, la UART y los LEDs

## Qué verás en tu placa

La placa contesta los ping en **192.168.100.50**. La **OLED** cuenta las tramas, las preguntas ARP y los ping. Los LEDs muestran los ping respondidos, en binario.

## Qué aprendes

- Recibir y enviar tramas Ethernet, con su CRC.
- Responder a los protocolos ARP e ICMP.

## Qué necesitas

- Cable de red entre la placa y la PC (o el router).

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).
4. Pon la tarjeta de red de la PC en la misma red: por ejemplo, IP `192.168.100.1` y máscara `255.255.255.0`.
5. En un terminal, escribe `ping 192.168.100.50`.

El diseño trabaja solo a 100 Mb y con ping cortos, como los que se envían por defecto.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`ajusta.vhd`](src/ajusta.vhd) · [`contador.vhd`](src/contador.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`mdio.vhd`](src/mdio.vhd) · [`memoria.vhd`](src/memoria.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`recibe.vhd`](src/recibe.vhd) · [`responde.vhd`](src/responde.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`ping.vhd`](src/ping.vhd).

## Máquinas de estados

`recibe.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_recibe_estado-oscuro.png">
  <img src="docs/fsm_recibe_estado.png" alt="Máquina de estados recibe.estado">
</picture>

[SVG](docs/fsm_recibe_estado.svg)

`responde.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_responde_estado-oscuro.png">
  <img src="docs/fsm_responde_estado.png" alt="Máquina de estados responde.estado">
</picture>

[SVG](docs/fsm_responde_estado.svg)

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Cambia la dirección IP en `placa.vhd` (y el texto en `pantalla.vhd`).

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `rmii_refclk` | Ethernet LAN8742A | 58 |
| `rmii_crs_dv` | Ethernet LAN8742A | 61 |
| `rmii_rxd[0..1]` | Ethernet LAN8742A | 62 63 |
| `rmii_tx_en` | Ethernet LAN8742A | 57 |
| `rmii_txd[0..1]` | Ethernet LAN8742A | 56 54 |
| `rmii_mdc` | Ethernet LAN8742A | 59 |
| `rmii_mdio` | Ethernet LAN8742A | 60 |
| `rx` | UART, desde la PC | 3 |
| `tx` | UART, hacia la PC | 4 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
