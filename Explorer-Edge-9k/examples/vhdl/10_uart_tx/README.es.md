# 10 · UART: transmitir

[English](README.md)

![Vista previa](docs/preview.png)

La placa envía `Hola desde la Explorer Edge-9k` a la PC cada segundo, a **115200 baudios** (8 datos, sin paridad, 1 bit de parada). Enseña comunicación serie: los bits de un byte salen **uno tras otro** por un solo cable.

## Bloques

- `transmisor.vhd`: envía un byte.
- `mensaje.vhd`: entrega el texto carácter por carácter.
- `divisor.vhd`: un pulso por segundo.
- `placa.vhd`: la frecuencia del reloj de la placa.
- `uart_tx.vhd`: une los bloques.

## Pines

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `tx` | UART → PC | 51 |

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).
3. Abre un monitor serie a **115200** en el puerto de la placa (en Linux suele ser `/dev/ttyUSB1`). También sirve un módulo USB-serie de 3,3 V: su RXD al **pin 51** y GND con GND.

En la V1.0, LD6 comparte línea con este pin: es normal verlo encendido y parpadear al enviar.

## Prueba tú

Cambia `TEXTO` en `mensaje.vhd` por tu nombre.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
