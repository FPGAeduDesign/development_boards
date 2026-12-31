# 10 · UART: transmitir

[English](README.md) · [← 09](../09_semaforo/README.es.md) · [Todos los ejemplos](../../README.es.md) · [11 →](../11_uart_rx/README.es.md)

<img src="docs/portada.png" width="600" alt="UART: transmitir">

**Nivel 3** · VHDL · usa la UART del USB-C

## Qué verás en tu placa

La placa envía cada segundo `Hola desde la Kallpax Core-20k`.

## Qué aprendes

- Armar una trama serie: inicio, 8 datos y parada.
- Enviar un texto letra por letra.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).
4. La placa crea **dos puertos serie**: la UART es el **segundo** (en Linux suele ser `/dev/ttyUSB1`). Ábrelo a **115200 baudios**, 8 bits, sin paridad.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`divisor.vhd`](src/divisor.vhd) · [`mensaje.vhd`](src/mensaje.vhd) · [`placa.vhd`](src/placa.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`uart_tx.vhd`](src/uart_tx.vhd).

## Prueba tú

Escribe tu nombre en `mensaje.vhd`.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `tx` | UART, hacia la PC | 4 |

Todas las señales son de 3.3 V.

</details>
