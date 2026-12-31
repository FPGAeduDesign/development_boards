# 02 · Compuertas lógicas

[English](README.md) · [← 01](../01_interruptores/README.es.md) · [Todos los ejemplos](../../README.es.md) · [03 →](../03_binario_oled/README.es.md)

<img src="docs/portada.png" width="600" alt="Compuertas lógicas">

**Nivel 1** · VHDL · usa SW1, SW2 y los 8 LEDs

## Qué verás en tu placa

Mueve **SW1** (A) y **SW2** (B). Cada LED es una compuerta distinta:

| LD1 | LD2 | LD3 | LD4 | LD5 | LD6 | LD7 | LD8 |
|---|---|---|---|---|---|---|---|
| AND | OR | XOR | NAND | NOR | XNOR | NOT A | NOT B |

Con los dos interruptores abajo se encienden cinco LEDs, de LD4 a LD8: es lo correcto.

## Qué aprendes

- Escribir ecuaciones lógicas.
- Comprobar una tabla de verdad.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`placa.vhd`](src/placa.vhd) · [`compuertas.vhd`](src/compuertas.vhd).

## Prueba tú

Haz que LD1 sea la mayoría de tres interruptores.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `sw[0..1]` | SW1 a SW2 | 7 10 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
