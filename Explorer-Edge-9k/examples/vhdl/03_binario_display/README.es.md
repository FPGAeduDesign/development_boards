# 03 · Binario a display

[English](README.md)

![Vista previa](docs/preview.png)

Con los cuatro interruptores formas un número en binario y el display lo muestra en hexadecimal, de 0 a F. **DIP 1 es el bit de más peso**: ON, OFF, ON, OFF es `1010`, que se ve como **A**. Enseña un **decodificador** y cómo usar un bloque dentro de otro.

## Bloques

- `deco7seg.vhd`: número de 4 bits a segmentos.
- `binario_display.vhd`: conecta interruptores, decodificador y display.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `sw[0]` | DIP 1 | 11 | 1.8 V |
| `sw[1]` | DIP 2 | 13 | 1.8 V |
| `sw[2]` | DIP 3 | 14 | 1.8 V |
| `sw[3]` | DIP 4 | 15 | 1.8 V |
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

## Prueba tú

Cambia `dig` para mostrar el número en otro dígito, o en los cuatro a la vez.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
