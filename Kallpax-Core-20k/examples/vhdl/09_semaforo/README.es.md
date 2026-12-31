# 09 · Semáforo

[English](README.md) · [← 08](../08_pwm/README.es.md) · [Todos los ejemplos](../../README.es.md) · [10 →](../10_uart_tx/README.es.md)

<img src="docs/portada.png" width="600" alt="Semáforo">

**Nivel 2** · VHDL · usa los LEDs, la OLED y S1

## Qué verás en tu placa

**Verde** 5 s, **amarillo** 2 s y **rojo** 5 s. Los LEDs de la placa son rojos, así que se distinguen por su posición:

| LED | Significa |
|---|---|
| LD1, LD2, LD3 | rojo, amarillo y verde de los autos |
| LD7 | peatón: espere |
| LD8 | peatón: cruce |

La **OLED** dice el estado y los segundos que faltan. **S1** es el botón de peatón: en verde, lo acorta a 2 s.

## Qué aprendes

- Diseñar una máquina de estados.
- Llevar una cuenta regresiva en cada estado.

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

Archivos: [`control.vhd`](src/control.vhd) · [`divisor.vhd`](src/divisor.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`letras.vhd`](src/letras.vhd) · [`oled.vhd`](src/oled.vhd) · [`placa.vhd`](src/placa.vhd) · [`textos.vhd`](src/textos.vhd) · [`semaforo.vhd`](src/semaforo.vhd).

## Máquinas de estados

`control.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_control_estado-oscuro.png">
  <img src="docs/fsm_control_estado.png" alt="Máquina de estados control.estado">
</picture>

[SVG](docs/fsm_control_estado.svg)

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Cambia los tiempos en `control.vhd`.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `btn` | S1 | 34 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
