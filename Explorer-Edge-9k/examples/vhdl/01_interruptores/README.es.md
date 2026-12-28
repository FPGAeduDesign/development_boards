# 01 · Interruptores → LEDs

[English](README.md) · [Todos los ejemplos](../../README.es.md) · [02 →](../02_compuertas/README.es.md)

<img src="docs/portada.png" width="600" alt="Interruptores → LEDs">

**Nivel 1** · VHDL · usa DIP y LEDs

Cada interruptor DIP enciende su LED. Es el primer proyecto: sirve para comprobar que la placa, las herramientas y la carga funcionan.

## Qué aprendes

- Conectar entradas con salidas en VHDL.
- Hacer el flujo completo: compilar y cargar la placa.

## Cómo usarlo

1. Abre esta carpeta en VS Code con la extensión **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM: se borra al desconectar).
3. Mueve los interruptores: DIP 1 a 4 encienden LD1 a LD4.

Los pines que el diseño no usa los deja apagados la extensión.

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
| `sw[0]` | DIP 1 | 11 | 1.8 V |
| `sw[1]` | DIP 2 | 13 | 1.8 V |
| `sw[2]` | DIP 3 | 14 | 1.8 V |
| `sw[3]` | DIP 4 | 15 | 1.8 V |
| `led[0]` | LD1 | 47 | 3.3 V |
| `led[1]` | LD2 | 53 | 3.3 V |
| `led[2]` | LD3 | 49 | 3.3 V |
| `led[3]` | LD4 | 48 | 3.3 V |

</details>
