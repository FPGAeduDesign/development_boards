# 02 · Compuertas lógicas

[English](README.md) · [← 01](../01_interruptores/README.es.md) · [Todos los ejemplos](../../README.es.md) · [03 →](../03_binario_display/README.es.md)

<img src="docs/portada.png" width="600" alt="Compuertas lógicas">

**Nivel 1** · VHDL · usa DIP 1, DIP 2 y LEDs

Con dos interruptores ves a la vez ocho compuertas: cada LED muestra el resultado de una.

## Qué aprendes

- Las compuertas lógicas y sus negadas.
- Que en hardware todas trabajan a la vez.

## Tabla de verdad (LD1 a LD8)

| a | b | AND | OR | XOR | NAND | NOR | XNOR | NOT a | NOT b |
|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 |

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).
3. Prueba las cuatro combinaciones de DIP 1 y DIP 2 y compara con la tabla.

> [!WARNING]
> **V1.0:** no presiones SW1 ni SW2 con este diseño; comparten línea con LD3 y LD4.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `a` | DIP 1 | 11 | 1.8 V |
| `b` | DIP 2 | 13 | 1.8 V |
| `led[0]` | LD1 (AND) | 47 | 3.3 V |
| `led[1]` | LD2 (OR) | 53 | 3.3 V |
| `led[2]` | LD3 (XOR) | 49 | 3.3 V |
| `led[3]` | LD4 (NAND) | 48 | 3.3 V |
| `led[4]` | LD5 (NOR) | 50 | 3.3 V |
| `led[5]` | LD6 (XNOR) | 51 | 3.3 V |
| `led[6]` | LD7 (NOT a) | 54 | 3.3 V |
| `led[7]` | LD8 (NOT b) | 55 | 3.3 V |

</details>
