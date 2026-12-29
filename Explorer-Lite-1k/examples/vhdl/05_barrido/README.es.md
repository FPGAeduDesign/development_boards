# 05 · Barrido de LEDs

[English](README.md) · [← 04](../04_parpadeo/README.es.md) · [Todos los ejemplos](../../README.es.md) · [06 →](../06_contador/README.es.md)

<img src="docs/portada.png" width="600" alt="Barrido de LEDs">

**Nivel 2** · VHDL · usa los 4 LEDs

## Qué verás en tu placa

Los LEDs se llenan de LED4 a LED7, se apagan y se llenan de LED7 a LED4.

## Qué aprendes

- Registros de desplazamiento.
- Que un divisor marque el ritmo sin crear otro reloj.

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

- [`barrido.vhd`](src/barrido.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`llenado.vhd`](src/llenado.vhd)
- [`placa.vhd`](src/placa.vhd)

## Prueba tú

Cambia `CICLOS_PASO` para que vaya más rápido o más lento.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `led[0]` | LED4 | 24 |
| `led[1]` | LED5 | 23 |
| `led[2]` | LED6 | 22 |
| `led[3]` | LED7 | 21 |

Todas las señales son de 3.3 V.

</details>
