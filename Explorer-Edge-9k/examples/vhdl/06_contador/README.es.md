# 06 · Contador en el display

[English](README.md) · [← 05](../05_barrido/README.es.md) · [Todos los ejemplos](../../README.es.md) · [07 →](../07_pulsadores/README.es.md)

<img src="docs/portada.png" width="600" alt="Contador en el display">

**Nivel 2** · VHDL · usa el display, SW1 y DIP 4

El display cuenta de 0000 a 9999, 33 números por segundo. Con el DIP 4 en ON cuenta hacia atrás y SW1 lo pone en cero. Enseña **contadores BCD** encadenados y **multiplexado**: solo un dígito está encendido a la vez, pero cambian tan rápido que se ven los cuatro.

## Qué aprendes

- Encadenar contadores BCD.
- Multiplexar cuatro dígitos.

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).

En la V1.0, SW1 comparte línea con LD3: es normal que LD3 se encienda al presionarlo.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `placa.vhd`: la frecuencia del reloj de la placa; los tiempos se calculan a partir de ella.
- `display.vhd`: muestra cuatro dígitos por turnos.
- `divisor.vhd`: marca el ritmo de la cuenta y del refresco.
- `bcd.vhd`: un dígito decimal; se usa cuatro veces.
- `deco7seg.vhd`: número a segmentos.
- `contador.vhd`: une los bloques.

## ¿Por qué no usar `/ 10` y `mod 10`?

Dividir en hardware ocupa miles de LUTs y el diseño no cabe en este FPGA. Contar directamente en decimal usa muy pocas.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rst` | SW1 | 49 | 3.3 V |
| `dir` | DIP 4 | 15 | 1.8 V |
| `seg[0]` | A | 84 | 1.8 V |
| `seg[1]` | B | 82 | 1.8 V |
| `seg[2]` | C | 80 | 1.8 V |
| `seg[3]` | D | 77 | 3.3 V |
| `seg[4]` | E | 76 | 3.3 V |
| `seg[5]` | F | 83 | 1.8 V |
| `seg[6]` | G | 81 | 1.8 V |
| `seg[7]` | punto | 79 | 1.8 V |
| `dig[0]` | DIG1 | 85 | 1.8 V |
| `dig[1]` | DIG2 | 86 | 1.8 V |
| `dig[2]` | DIG3 | 3 | 1.8 V |
| `dig[3]` | DIG4 | 4 | 1.8 V |

</details>
