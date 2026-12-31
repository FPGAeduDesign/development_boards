# 08 · Ola de brillo con PWM

[English](README.md) · [← 07](../07_pulsadores/README.es.md) · [Todos los ejemplos](../../README.es.md) · [09 →](../09_semaforo/README.es.md)

<img src="docs/portada.png" width="600" alt="Ola de brillo con PWM">

**Nivel 2** · VHDL · usa los 8 LEDs

## Qué verás en tu placa

Una ola de brillo recorre los 8 LEDs, una vez por segundo. Cada LED sube y baja su brillo poco a poco, algo después que el anterior.

## Qué aprendes

- Regular el brillo con PWM.
- Corregir el brillo para que el ojo lo vea parejo.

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

Archivos: [`ola.vhd`](src/ola.vhd) · [`placa.vhd`](src/placa.vhd) · [`pwm.vhd`](src/pwm.vhd).

## Prueba tú

Quita el cuadrado (`t * t`) y compara cómo se ve.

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
