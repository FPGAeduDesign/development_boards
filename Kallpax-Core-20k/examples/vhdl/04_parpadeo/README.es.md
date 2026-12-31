# 04 · Parpadeo de un LED

[English](README.md) · [← 03](../03_binario_oled/README.es.md) · [Todos los ejemplos](../../README.es.md) · [05 →](../05_barrido/README.es.md)

<img src="docs/portada.png" width="600" alt="Parpadeo de un LED">

**Nivel 1** · VHDL · usa el reloj de 100 MHz y LD1

## Qué verás en tu placa

**LD1** cambia cada medio segundo: 0,5 s encendido y 0,5 s apagado.

## Qué aprendes

- Contar ciclos de un reloj de 100 MHz.
- Usar un pulso de habilitación en vez de otro reloj.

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

Archivos: [`divisor.vhd`](src/divisor.vhd) · [`placa.vhd`](src/placa.vhd) · [`parpadeo.vhd`](src/parpadeo.vhd).

## Prueba tú

Haz que parpadee cinco veces por segundo.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `led` | LD1 | 9 |

Todas las señales son de 3.3 V.

</details>
