# 08 · LED RGB con PWM

[English](README.md)

![Vista previa](docs/preview.png)

El LED RGB sube de apagado a máximo brillo en rojo, luego en verde y luego en azul, un segundo cada uno. Enseña **PWM**: el brillo depende de cuánto tiempo está encendida la salida en cada periodo.

## Bloques

- `placa.vhd`: la frecuencia del reloj de la placa; los tiempos se calculan a partir de ella.
- `rampa.vhd`: decide el nivel de brillo y el color.
- `pwm.vhd`: convierte el nivel en pulsos.
- `rgb_pwm.vhd`: une los dos bloques.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rst` | SW1 | 49 | 3.3 V |
| `rgb[0]` | Rojo | 16 | 1.8 V |
| `rgb[1]` | Verde | 18 | 3.3 V |
| `rgb[2]` | Azul | 17 | 3.3 V |

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).
3. Presiona SW1 para volver a empezar en rojo.

En la V1.0, SW1 comparte línea con LD3: es normal que LD3 se encienda al presionarlo.

## Prueba tú

Haz que dos colores se enciendan a la vez para obtener amarillo, cian o magenta.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
