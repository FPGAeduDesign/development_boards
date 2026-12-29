# 09 · Semáforo

[English](README.md) · [← 08](../08_rgb_pwm/README.es.md) · [Todos los ejemplos](../../README.es.md) · [10 →](../10_uart_tx/README.es.md)

<img src="docs/portada.png" width="600" alt="Semáforo">

**Nivel 2** · VHDL · usa el LED RGB, el display y SW1

## Qué verás en tu placa

**Verde** 5 s, **amarillo** 2 s y **rojo** 5 s. El dígito de la derecha muestra los segundos que faltan. **SW1** es el botón de peatón: en verde, lo acorta a 2 s. El amarillo se ve algo anaranjado.

## Qué aprendes

- Diseñar una máquina de estados.
- Llevar una cuenta regresiva en cada estado.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 o posterior.
2. Conecta el USB-C marcado **JTAG**.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> El verde del LED RGB comparte el pin 11 con la salida del CH340. **Desconecta el cable USB-C marcado UART** antes de cargar este ejemplo y usa solo el de JTAG.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- [`control.vhd`](src/control.vhd)
- [`deco7seg.vhd`](src/deco7seg.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`semaforo.vhd`](src/semaforo.vhd)

## Máquinas de estados

`control.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_control_estado-oscuro.png">
  <img src="docs/fsm_control_estado.png" alt="control.estado">
</picture>

[SVG](docs/fsm_control_estado.svg)

## Prueba tú

Cambia los tiempos en `control.vhd`.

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
| `peaton` | SW1 | 13 |
| `rgb[0]` | RGB rojo | 9 |
| `rgb[1]` | RGB verde | 11 |
| `rgb[2]` | RGB azul | 10 |

Todas las señales son de 3.3 V.

</details>
