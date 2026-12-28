# 09 · Semáforo

[English](README.md) · [← 08](../08_rgb_pwm/README.es.md) · [Todos los ejemplos](../../README.es.md) · [10 →](../10_uart_tx/README.es.md)

<img src="docs/portada.png" width="600" alt="Semáforo">

**Nivel 2** · VHDL · usa el LED RGB, el display y SW1

El LED RGB funciona como un semáforo: **verde** 5 s, **amarillo** 2 s y **rojo** 5 s. El dígito de la derecha muestra los segundos que faltan. SW1 es el botón de peatón: si hay verde, lo acorta a 2 s. Enseña **máquinas de estados**.

## Qué aprendes

- Diseñar una máquina de estados.
- Llevar una cuenta regresiva en cada estado.

## Estados

```text
VERDE ──► AMARILLO ──► ROJO ──► VERDE
```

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

- `control.vhd`: la máquina de estados y la cuenta regresiva.
- `divisor.vhd`: un pulso por segundo.
- `deco7seg.vhd`: número a segmentos.
- `placa.vhd`: la frecuencia del reloj de la placa.
- `semaforo.vhd`: une los bloques.

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`control.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_control_estado-oscuro.png">
  <img src="docs/fsm_control_estado.png" alt="Máquina de estados control.estado">
</picture>

[SVG](docs/fsm_control_estado.svg)

## Prueba tú

Cambia los tiempos en `control.vhd`, o añade un estado de verde parpadeante.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `peaton` | SW1 | 49 | 3.3 V |
| `rgb[0]` | Rojo | 16 | 1.8 V |
| `rgb[1]` | Verde | 18 | 3.3 V |
| `rgb[2]` | Azul | 17 | 3.3 V |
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
