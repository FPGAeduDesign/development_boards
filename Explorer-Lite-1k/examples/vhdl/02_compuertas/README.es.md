# 02 · Compuertas lógicas

[English](README.md) · [← 01](../01_interruptores/README.es.md) · [Todos los ejemplos](../../README.es.md) · [03 →](../03_binario_display/README.es.md)

<img src="docs/portada.png" width="600" alt="Compuertas lógicas">

**Nivel 1** · VHDL · usa DIP 1, DIP 2 y LEDs

## Qué verás en tu placa

DIP 1 es `a` y DIP 2 es `b`. Cada LED muestra una compuerta.

| a | b | LED4 AND | LED5 OR | LED6 XOR | LED7 NAND |
|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 1 |
| 1 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 1 | 1 | 0 | 0 |

## Qué aprendes

- Las compuertas lógicas básicas.
- Que en hardware todas trabajan a la vez.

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

- [`compuertas.vhd`](src/compuertas.vhd)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `a` | DIP 1 | 20 |
| `b` | DIP 2 | 19 |
| `led[0]` | LED4 | 24 |
| `led[1]` | LED5 | 23 |
| `led[2]` | LED6 | 22 |
| `led[3]` | LED7 | 21 |

Todas las señales son de 3.3 V.

</details>
