# 11 · UART: recibir

[English](README.md) · [← 10](../10_uart_tx/README.es.md) · [Todos los ejemplos](../../README.es.md) · [12 →](../12_escaner_i2c/README.es.md)

<img src="docs/portada.png" width="600" alt="UART: recibir">

**Nivel 3** · VHDL · usa UART y display

## Qué verás en tu placa

Lo que escribes en el monitor serie (115200, puerto del USB-C **UART**) llega a la placa: cada **número** aparece en el display y empuja a los anteriores. La placa te devuelve cada tecla.

## Qué aprendes

- Detectar el bit de inicio.
- Muestrear cada bit por la mitad.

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

- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`display.vhd`](src/display.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`receptor.vhd`](src/receptor.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)
- [`uart_rx.vhd`](src/uart_rx.vhd)

## Prueba tú

Haz que la tecla `c` ponga el display en cero.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `seg[0]` | A | 34 |
| `seg[1]` | B | 32 |
| `seg[2]` | C | 30 |
| `seg[3]` | D | 29 |
| `seg[4]` | E | 28 |
| `seg[5]` | F | 33 |
| `seg[6]` | G | 31 |
| `seg[7]` | punto | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |
| `rx` | UART RX (CH340) | 11 |
| `tx` | UART TX (CH340) | 10 |

Todas las señales son de 3.3 V.

</details>
