# 08 · LED RGB con PWM

[English](README.md) · [← 07](../07_pulsadores/README.es.md) · [Todos los ejemplos](../../README.es.md) · [09 →](../09_semaforo/README.es.md)

<img src="docs/portada.png" width="600" alt="LED RGB con PWM">

**Nivel 2** · VHDL · usa el LED RGB y SW1

## Qué verás en tu placa

El LED RGB sube de apagado a máximo brillo en rojo, luego en verde y luego en azul, un segundo cada uno. **SW1** vuelve a empezar en rojo.

## Qué aprendes

- Regular el brillo con PWM.
- Separar quién decide el nivel de quién genera los pulsos.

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

- [`placa.vhd`](src/placa.vhd)
- [`pwm.vhd`](src/pwm.vhd)
- [`rampa.vhd`](src/rampa.vhd)
- [`rgb_pwm.vhd`](src/rgb_pwm.vhd)

## Prueba tú

Enciende dos colores a la vez para obtener amarillo, cian o magenta.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `rst` | SW1 | 13 |
| `rgb[0]` | RGB rojo | 9 |
| `rgb[1]` | RGB verde | 11 |
| `rgb[2]` | RGB azul | 10 |

Todas las señales son de 3.3 V.

</details>
