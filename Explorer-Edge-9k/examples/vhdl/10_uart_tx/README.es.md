# 10 · UART: transmitir

[English](README.md) · [← 09](../09_semaforo/README.es.md) · [Todos los ejemplos](../../README.es.md) · [11 →](../11_uart_rx/README.es.md)

<img src="docs/portada.png" width="600" alt="UART: transmitir">

**Nivel 3** · VHDL · usa UART

La placa envía `Hola desde la Explorer Edge-9k` a la PC cada segundo, a **115200 baudios** (8 datos, sin paridad, 1 bit de parada). Enseña comunicación serie: los bits de un byte salen **uno tras otro** por un solo cable.

## Qué aprendes

- El formato de un byte en serie: inicio, datos y parada.
- Generar la velocidad de 115200 baudios.

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).
3. Abre un monitor serie a **115200** en el puerto de la placa (en Linux suele ser `/dev/ttyUSB1`). También sirve un módulo USB-serie de 3,3 V: su RXD al **pin 51** y GND con GND.

En la V1.0, LD6 comparte línea con este pin: es normal verlo encendido y parpadear al enviar.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `transmisor.vhd`: envía un byte.
- `mensaje.vhd`: entrega el texto carácter por carácter.
- `divisor.vhd`: un pulso por segundo.
- `placa.vhd`: la frecuencia del reloj de la placa.
- `uart_tx.vhd`: une los bloques.

## Prueba tú

Cambia `TEXTO` en `mensaje.vhd` por tu nombre.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 52 |
| `tx` | UART → PC | 51 |

</details>
