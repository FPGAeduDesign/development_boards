# 10 · UART: transmitir

[English](README.md) · [← 09](../09_semaforo/README.es.md) · [Todos los ejemplos](../../README.es.md) · [11 →](../11_uart_rx/README.es.md)

<img src="docs/portada.png" width="600" alt="UART: transmitir">

**Nivel 3** · VHDL · usa UART

## Qué verás en tu placa

La placa envía `Hola desde la Explorer Lite-1k` cada segundo, a **115200 baudios**, por el USB-C marcado **UART** (CH340). Por ejemplo, en Linux: `screen /dev/ttyUSB0 115200` (el número puede variar; se sale con Ctrl+A, K, y).

El azul del LED RGB comparte este pin: es normal verlo parpadear.

## Qué aprendes

- El formato de un byte en serie: inicio, datos y parada.
- Generar 115200 baudios.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 o posterior.
2. Conecta el USB-C marcado **JTAG**.
3. Pulsa **Build and Program** (carga en SRAM).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- [`divisor.vhd`](src/divisor.vhd)
- [`mensaje.vhd`](src/mensaje.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)
- [`uart_tx.vhd`](src/uart_tx.vhd)

## Prueba tú

Cambia `TEXTO` en `mensaje.vhd` por tu nombre.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `tx` | UART TX (CH340) | 10 |

Todas las señales son de 3.3 V.

</details>
