# 07 · Contador manual

[English](README.md) · [← 06](../06_contador/README.es.md) · [Todos los ejemplos](../../README.es.md) · [08 →](../08_pwm/README.es.md)

<img src="docs/portada.png" width="600" alt="Contador manual">

**Nivel 2** · VHDL · usa los pulsadores S1 a S3 y los LEDs

## Qué verás en tu placa

**S1** suma 1 y **S2** resta 1. **S3** vuelve a cero. Los 8 LEDs muestran la cuenta en binario, con **LD1** como bit 0. Cada pulsación cuenta una sola vez.

## Qué aprendes

- Quitar los rebotes de un pulsador.
- Convertir una pulsación en un pulso de un ciclo.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> **S3** comparte pin con la microSD. Saca la tarjeta antes de usarlo.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`antirrebote.vhd`](src/antirrebote.vhd) · [`placa.vhd`](src/placa.vhd) · [`pulsadores.vhd`](src/pulsadores.vhd).

## Prueba tú

Haz que S1 siga sumando si lo mantienes presionado.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `inc` | S1 | 34 |
| `dec` | S2 | 35 |
| `rst` | S3 | 38 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
