# 05 · Barrido de 8 LEDs

[English](README.md)

![Vista previa](docs/preview.png)

Los LEDs se llenan de LD1 a LD8, se apagan y se llenan de LD8 a LD1. Enseña diseño estructural: un **divisor** marca el ritmo y un **registro de desplazamiento** mueve la luz, ambos con el mismo reloj de 27 MHz.

## Bloques

- `placa.vhd`: la frecuencia del reloj de la placa; los tiempos se calculan a partir de ella.
- `divisor.vhd`: un pulso cada 90 ms.
- `llenado.vhd`: registro de desplazamiento de 8 bits.
- `barrido.vhd`: une los dos bloques.

## Pines

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `led[0]` | LD1 | 47 |
| `led[1]` | LD2 | 53 |
| `led[2]` | LD3 | 49 |
| `led[3]` | LD4 | 48 |
| `led[4]` | LD5 | 50 |
| `led[5]` | LD6 | 51 |
| `led[6]` | LD7 | 54 |
| `led[7]` | LD8 | 55 |

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).

**Importante (V1.0):** no presiones SW1 ni SW2 mientras corre este diseño; comparten línea con LD3 y LD4.

## Prueba tú

Cambia `CICLOS_PASO` para que vaya más rápido o más lento.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
