# 04 · Parpadeo de un LED

[English](README.md) · [← 03](../03_binario_display/README.es.md) · [Todos los ejemplos](../../README.es.md) · [05 →](../05_barrido/README.es.md)

<img src="docs/portada.png" width="600" alt="Parpadeo de un LED">

**Nivel 1** · VHDL · usa LD1 y el reloj

LD1 se enciende medio segundo y se apaga medio segundo. Es el primer diseño con **reloj**: como la FPGA cuenta 27 millones de ciclos por segundo, para ver un cambio hay que **contar ciclos**.

## Qué aprendes

- Dividir el reloj contando ciclos.
- Calcular tiempos a partir de la frecuencia.

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `placa.vhd`: la frecuencia del reloj de la placa; los tiempos se calculan a partir de ella.
- `divisor.vhd`: da un pulso cada cierto número de ciclos.
- `parpadeo.vhd`: cambia el LED con cada pulso.

## Prueba tú

Cambia `CLK_HZ / 2` por `CLK_HZ / 10`. ¿Cuántas veces parpadea por segundo?

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `led` | LD1 | 47 |

</details>
