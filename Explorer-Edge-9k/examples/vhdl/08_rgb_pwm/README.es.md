# 08 · LED RGB con PWM

[English](README.md) · [← 07](../07_pulsadores/README.es.md) · [Todos los ejemplos](../../README.es.md) · [09 →](../09_semaforo/README.es.md)

<img src="docs/portada.png" width="600" alt="LED RGB con PWM">

**Nivel 2** · VHDL · usa el LED RGB y SW1

El LED RGB sube de apagado a máximo brillo en rojo, luego en verde y luego en azul, un segundo cada uno. Enseña **PWM**: el brillo depende de cuánto tiempo está encendida la salida en cada periodo.

## Qué aprendes

- Regular el brillo con PWM.
- Separar quién decide el nivel de quién genera los pulsos.

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).
3. Presiona SW1 para volver a empezar en rojo.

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
- `rampa.vhd`: decide el nivel de brillo y el color.
- `pwm.vhd`: convierte el nivel en pulsos.
- `rgb_pwm.vhd`: une los dos bloques.

## Prueba tú

Haz que dos colores se enciendan a la vez para obtener amarillo, cian o magenta.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rst` | SW1 | 49 | 3.3 V |
| `rgb[0]` | Rojo | 16 | 1.8 V |
| `rgb[1]` | Verde | 18 | 3.3 V |
| `rgb[2]` | Azul | 17 | 3.3 V |

</details>
