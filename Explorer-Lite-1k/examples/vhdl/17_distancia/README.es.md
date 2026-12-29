# 17 · Regla con ultrasonido

[English](README.md) · [← 16](../16_oled_sh1106/README.es.md) · [Todos los ejemplos](../../README.es.md) · [18 →](../18_distancia_oled/README.es.md)

<img src="docs/portada.png" width="600" alt="Regla con ultrasonido">

**Nivel 3** · VHDL · usa un sensor HC-SR04 y el display

## Qué verás en tu placa

El display muestra la distancia en centímetros con un decimal, por ejemplo `025.7`. `000.0` significa que el sensor no responde.

## Cómo conectar el sensor

Directo en la fila del LCD, con los sensores mirando hacia afuera de la placa. La propia FPGA lo alimenta:

| HC-SR04 | `Vcc` | `Trig` | `Echo` | `Gnd` |
|---|---|---|---|---|
| Pin | **40** | 41 | 42 | **43** |

> [!CAUTION]
> Un pin de la FPGA no es una fuente de alimentación. Se probó con un módulo **RCWL-9610A**, que funciona a 3,3 V y consume poco. **No uses un HC-SR04 que solo admita 5 V** ni lo pongas al revés: puedes dañar la placa. La forma segura es cablear `Vcc` a 3V3 y `Gnd` a GND, dejando `Trig` en 41 y `Echo` en 42.

## Precisión

Muestra **décimas de centímetro** y la mediana de las tres últimas lecturas, para descartar una suelta. El decimal es resolución, no exactitud: espera alrededor de ±1 cm, según el ángulo del objeto y la temperatura (se supone 20 °C). Para calibrar, compara con una regla y ajusta `CICLOS_PASO`.

## Qué aprendes

- Disparar un sensor y cronometrar su eco.
- Contar en BCD directamente en milímetros, sin divisiones.
- Filtrar con la mediana de tres.
- Reutilizar el display de los ejemplos anteriores.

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

- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`display.vhd`](src/display.vhd)
- [`distancia.vhd`](src/distancia.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`filtro.vhd`](src/filtro.vhd)
- [`medidor.vhd`](src/medidor.vhd)
- [`placa.vhd`](src/placa.vhd)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `vcc` | HC-SR04 Vcc | 40 |
| `disparo` | HC-SR04 Trig | 41 |
| `eco` | HC-SR04 Echo | 42 |
| `gnd` | HC-SR04 Gnd | 43 |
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
