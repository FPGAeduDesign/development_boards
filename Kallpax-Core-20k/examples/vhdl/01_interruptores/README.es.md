# 01 · Interruptores → LEDs

[English](README.md) · [Todos los ejemplos](../../README.es.md) · [02 →](../02_compuertas/README.es.md)

<img src="docs/portada.png" width="600" alt="Interruptores → LEDs">

**Nivel 1** · VHDL · usa los 8 interruptores y los 8 LEDs

## Qué verás en tu placa

Cada interruptor enciende su LED: **SW1** a **LD1**, hasta **SW8** a **LD8**. Es el primer proyecto: comprueba que la placa, las herramientas y la carga funcionan.

## Qué aprendes

- Conectar entradas con salidas en VHDL.
- Recorrer todo el flujo: compilar y cargar la placa.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`interruptores.vhd`](src/interruptores.vhd).

## Prueba tú

Invierte los LEDs con `led <= not sw;`.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `sw[0..7]` | SW1 a SW8 | 7 10 12 23 25 27 29 32 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
