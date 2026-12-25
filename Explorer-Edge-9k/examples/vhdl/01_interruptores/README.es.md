# 01 · Interruptores → LEDs

[English](README.md)

![Vista previa](docs/preview.png)

Cada interruptor DIP enciende su LED. Es el primer proyecto: sirve para comprobar que la placa, las herramientas y la carga funcionan.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `sw[0]` | DIP 1 | 11 | 1.8 V |
| `sw[1]` | DIP 2 | 13 | 1.8 V |
| `sw[2]` | DIP 3 | 14 | 1.8 V |
| `sw[3]` | DIP 4 | 15 | 1.8 V |
| `led[0]` | LD1 | 47 | 3.3 V |
| `led[1]` | LD2 | 53 | 3.3 V |
| `led[2]` | LD3 | 49 | 3.3 V |
| `led[3]` | LD4 | 48 | 3.3 V |

## Cómo usarlo

1. Abre esta carpeta en VS Code con la extensión **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM: se borra al desconectar).
3. Mueve los interruptores: DIP 1 a 4 encienden LD1 a LD4.

Los pines que el diseño no usa los deja apagados la extensión.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
