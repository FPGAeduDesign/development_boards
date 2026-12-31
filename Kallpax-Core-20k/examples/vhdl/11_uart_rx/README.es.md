# 11 · UART: recibir

[English](README.md) · [← 10](../10_uart_tx/README.es.md) · [Todos los ejemplos](../../README.es.md) · [12 →](../12_oled/README.es.md)

<img src="docs/portada.png" width="600" alt="UART: recibir">

**Nivel 3** · VHDL · usa la UART del USB-C y los LEDs

## Qué verás en tu placa

Escribe una letra en el terminal: los LEDs muestran su código ASCII, con **LD1** como bit 0, y la placa te la devuelve (eco).

## Qué aprendes

- Recibir una trama serie leyendo en el centro de cada bit.
- Responder con el mismo dato.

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

Archivos: [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`uart_rx.vhd`](src/uart_rx.vhd).

## Prueba tú

Devuelve las letras en mayúscula.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `rx` | UART, desde la PC | 3 |
| `tx` | UART, hacia la PC | 4 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
