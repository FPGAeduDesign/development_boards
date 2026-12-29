# 04 · Parpadeo de un LED

[English](README.md) · [← 03](../03_binario_display/README.es.md) · [Todos los ejemplos](../../README.es.md) · [05 →](../05_barrido/README.es.md)

<img src="docs/portada.png" width="600" alt="Parpadeo de un LED">

**Nivel 1** · VHDL · usa LED4 y el reloj

## Qué verás en tu placa

LED4 se enciende medio segundo y se apaga medio segundo. La FPGA cuenta 27 millones de ciclos por segundo: para ver un cambio hay que **contar ciclos**.

## Qué aprendes

- Dividir el reloj contando ciclos.
- Calcular tiempos a partir de la frecuencia.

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

- [`divisor.vhd`](src/divisor.vhd)
- [`parpadeo.vhd`](src/parpadeo.vhd)
- [`placa.vhd`](src/placa.vhd)

## Prueba tú

Cambia `CLK_HZ / 2` por `CLK_HZ / 10`. ¿Cuántas veces parpadea por segundo?

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `led` | LED4 | 24 |

Todas las señales son de 3.3 V.

</details>
