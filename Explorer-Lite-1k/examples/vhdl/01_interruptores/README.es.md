# 01 · Interruptores → LEDs

[English](README.md) · [Todos los ejemplos](../../README.es.md) · [02 →](../02_compuertas/README.es.md)

<img src="docs/portada.png" width="600" alt="Interruptores → LEDs">

**Nivel 1** · VHDL · usa DIP y LEDs

## Qué verás en tu placa

Cada interruptor DIP enciende su LED: DIP 1 a 4 encienden LED4 a LED7. Sirve para comprobar que la placa, las herramientas y la carga funcionan.

## Qué aprendes

- Conectar entradas con salidas en VHDL.
- Hacer el flujo completo: compilar y cargar la placa.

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

- [`interruptores.vhd`](src/interruptores.vhd)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `sw[0]` | DIP 1 | 20 |
| `sw[1]` | DIP 2 | 19 |
| `sw[2]` | DIP 3 | 18 |
| `sw[3]` | DIP 4 | 17 |
| `led[0]` | LED4 | 24 |
| `led[1]` | LED5 | 23 |
| `led[2]` | LED6 | 22 |
| `led[3]` | LED7 | 21 |

Todas las señales son de 3.3 V.

</details>
