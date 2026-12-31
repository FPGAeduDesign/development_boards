# 05 · Barrido de 8 LEDs

[English](README.md) · [← 04](../04_parpadeo/README.es.md) · [Todos los ejemplos](../../README.es.md) · [06 →](../06_contador/README.es.md)

<img src="docs/portada.png" width="600" alt="Barrido de 8 LEDs">

**Nivel 2** · VHDL · usa los 8 LEDs

## Qué verás en tu placa

Los LEDs se encienden uno a uno hasta llenar la fila, se apagan y se llenan en el otro sentido. Cada paso dura 90 ms.

## Qué aprendes

- Desplazar los bits de un registro.
- Cambiar de sentido al llegar al final.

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

Archivos: [`divisor.vhd`](src/divisor.vhd) · [`llenado.vhd`](src/llenado.vhd) · [`placa.vhd`](src/placa.vhd) · [`barrido.vhd`](src/barrido.vhd).

## Prueba tú

Cambia `CICLOS_PASO` para que vaya al doble de velocidad.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
