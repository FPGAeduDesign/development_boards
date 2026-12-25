# 04 · Parpadeo de un LED

[English](README.md)

![Vista previa](docs/preview.png)

LD1 se enciende medio segundo y se apaga medio segundo. Es el primer diseño con **reloj**: como la FPGA cuenta 27 millones de ciclos por segundo, para ver un cambio hay que **contar ciclos**.

## Bloques

- `placa.vhd`: la frecuencia del reloj de la placa; los tiempos se calculan a partir de ella.
- `divisor.vhd`: da un pulso cada cierto número de ciclos.
- `parpadeo.vhd`: cambia el LED con cada pulso.

## Pines

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `led` | LD1 | 47 |

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).

## Prueba tú

Cambia `CLK_HZ / 2` por `CLK_HZ / 10`. ¿Cuántas veces parpadea por segundo?

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
