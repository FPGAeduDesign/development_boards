# 13 · Flash SPI

[English](README.md) · [← 12](../12_adc_oled/README.es.md) · [Todos los ejemplos](../../README.es.md) · [14 →](../14_hdmi_barras/README.es.md)

<img src="docs/portada.png" width="600" alt="Flash SPI">

**Nivel 3** · VHDL · usa Flash SPI, DIP y display

Lee la memoria Flash externa y muestra lo que contesta, en hexadecimal. Enseña **SPI**: un reloj, un cable de ida, uno de vuelta y una selección. **Solo lee**: nunca escribe ni borra la memoria.

| DIP 1 | DIP 2 | El display muestra |
|---|---|---|
| OFF | OFF | Fabricante y tipo del chip |
| OFF | ON | Capacidad |
| ON | OFF | Bytes 0 y 1 de la memoria |
| ON | ON | Bytes 2 y 3 |

## Qué aprendes

- El protocolo SPI.
- Organizar una lectura como una máquina de estados.

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).
3. Cambia DIP 1 y DIP 2.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `spi.vhd`: envía y recibe un byte.
- `lector.vhd`: las órdenes para la Flash.
- `display.vhd` y `deco7seg.vhd`: cuatro cifras hexadecimales.
- `divisor.vhd`, `placa.vhd`, `flash_spi.vhd`.

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`lector.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_lector_estado-oscuro.png">
  <img src="docs/fsm_lector_estado.png" alt="Máquina de estados lector.estado">
</picture>

[SVG](docs/fsm_lector_estado.svg)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw[0]` | DIP 1 | 11 | 1.8 V |
| `sw[1]` | DIP 2 | 13 | 1.8 V |
| `flash_clk` | Flash MCLK | 59 | 3.3 V |
| `flash_cs` | Flash MCS | 60 | 3.3 V |
| `flash_mosi` | Flash MOSI | 61 | 3.3 V |
| `flash_miso` | Flash MISO | 62 | 3.3 V |
| `seg[0]` | A | 84 | 1.8 V |
| `seg[1]` | B | 82 | 1.8 V |
| `seg[2]` | C | 80 | 1.8 V |
| `seg[3]` | D | 77 | 3.3 V |
| `seg[4]` | E | 76 | 3.3 V |
| `seg[5]` | F | 83 | 1.8 V |
| `seg[6]` | G | 81 | 1.8 V |
| `seg[7]` | punto | 79 | 1.8 V |
| `dig[0]` | DIG1 | 85 | 1.8 V |
| `dig[1]` | DIG2 | 86 | 1.8 V |
| `dig[2]` | DIG3 | 3 | 1.8 V |
| `dig[3]` | DIG4 | 4 | 1.8 V |

</details>
