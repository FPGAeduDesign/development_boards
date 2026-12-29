# 03 · Binario a display

[English](README.md) · [← 02](../02_compuertas/README.es.md) · [Todos los ejemplos](../../README.es.md) · [04 →](../04_parpadeo/README.es.md)

<img src="docs/portada.png" width="600" alt="Binario a display">

**Nivel 1** · VHDL · usa DIP y display

## Qué verás en tu placa

Con los cuatro interruptores formas un número y el dígito de la derecha lo muestra en hexadecimal, de 0 a F. **DIP 1 es el bit de más peso.**

## Qué aprendes

- Escribir un decodificador de 7 segmentos.
- Usar un bloque dentro de otro.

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

- [`binario_display.vhd`](src/binario_display.vhd)
- [`deco7seg.vhd`](src/deco7seg.vhd)

## Prueba tú

Cambia `dig` para mostrar el número en otro dígito.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `sw[0]` | DIP 1 | 20 |
| `sw[1]` | DIP 2 | 19 |
| `sw[2]` | DIP 3 | 18 |
| `sw[3]` | DIP 4 | 17 |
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

Todas las señales son de 3.3 V.

</details>
