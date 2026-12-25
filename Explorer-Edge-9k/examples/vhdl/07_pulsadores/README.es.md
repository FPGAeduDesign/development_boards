# 07 · Contador manual

[English](README.md)

![Vista previa](docs/preview.png)

SW1 suma 1, SW2 resta 1 y los dos a la vez ponen el contador en 0000. Enseña **antirrebote**: un pulsador mecánico cambia muchas veces al presionarlo, y sin filtro contaría varias.

## Bloques

- `placa.vhd`: la frecuencia del reloj de la placa; los tiempos se calculan a partir de ella.
- `display.vhd`: muestra cuatro dígitos por turnos.
- `antirrebote.vhd`: filtra un pulsador y genera un pulso por cada presión.
- `bcd.vhd` y `deco7seg.vhd`: los mismos del contador anterior.
- `pulsadores.vhd`: une los bloques.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `inc` | SW1 | 49 | 3.3 V |
| `dec` | SW2 | 48 | 3.3 V |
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

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).

En la V1.0, SW1 y SW2 comparten línea con LD3 y LD4: es normal que se enciendan.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
