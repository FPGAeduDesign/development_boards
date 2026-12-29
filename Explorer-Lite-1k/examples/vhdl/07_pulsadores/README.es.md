# 07 · Contador manual

[English](README.md) · [← 06](../06_contador/README.es.md) · [Todos los ejemplos](../../README.es.md) · [08 →](../08_rgb_pwm/README.es.md)

<img src="docs/portada.png" width="600" alt="Contador manual">

**Nivel 2** · VHDL · usa SW1, SW2 y el display

## Qué verás en tu placa

**SW1** suma 1, **SW2** resta 1 y los dos a la vez vuelven a **0000**.

## Qué aprendes

- **Antirrebote:** un pulsador cambia muchas veces al presionarlo.
- Contar en BCD.
- Multiplexar el display.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 o posterior.
2. Conecta el USB-C marcado **JTAG**.
3. Pulsa **Build and Program** (carga en SRAM).

> [!NOTE]
> Los LEDs comparten línea con la selección de dígitos del display: es normal que se enciendan.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- [`antirrebote.vhd`](src/antirrebote.vhd)
- [`bcd.vhd`](src/bcd.vhd)
- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`display.vhd`](src/display.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`pulsadores.vhd`](src/pulsadores.vhd)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `seg[0]` | A | 34 |
| `seg[1]` | B | 32 |
| `seg[2]` | C | 30 |
| `seg[3]` | D | 29 |
| `seg[4]` | E | 28 |
| `seg[5]` | F | 33 |
| `seg[6]` | G | 31 |
| `seg[7]` | punto | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |
| `inc` | SW1 | 13 |
| `dec` | SW2 | 44 |

Todas las señales son de 3.3 V.

</details>
