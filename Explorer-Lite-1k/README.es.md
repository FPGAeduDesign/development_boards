# Explorer Lite-1k

[English](README.md) · [Todas las placas](../README.md)

La placa de entrada de la serie Explorer, con una FPGA **Gowin GW1NZ-1**, para dar los primeros pasos en diseño digital.

<img src="docs/img/placa.png" width="640" alt="Explorer Lite-1k">

## Qué trae

| Bloque | Detalle |
|---|---|
| Pantallas | Conector para LCD 16×2 y para OLED I2C |
| Display | 7 segmentos, 4 dígitos |
| Controles | 4 LEDs, 1 LED RGB, 4 interruptores y 2 pulsadores |
| Comunicación | UART (CH340) e I2C |
| Expansión | 29 pines GPIO |
| Memoria opcional | 🟠 PSRAM de 8 MB por SPI (opcional) |

## Especificaciones

| Recurso | Valor |
|---|---|
| Lógica | 1 152 LUT4 · 864 FF |
| Memoria de bloques | 72 Kbit |
| Flash de usuario | 64 Kbit |
| PLL | 1 |
| Reloj | 27 MHz |
| Programador | BL702 integrado, por USB-C |

Dispositivo: `GW1NZ-LV1`.

## Manual de usuario

<a href="docs/UserManualExplorerLite1k.pdf"><img src="docs/img/manual.png" alt="Páginas del manual"></a>

**[Abrir el manual (PDF, v1.3)](docs/UserManualExplorerLite1k.pdf)**: esquemáticos, ubicación de cada periférico y asignación de pines.

## Ejemplos

[14 ejemplos en VHDL](examples/README.es.md), probados en la placa: LEDs, display, RGB, UART, I2C, OLED y LCD.
