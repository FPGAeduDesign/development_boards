# 11 · UART: recibir

[English](README.md) · [← 10](../10_uart_tx/README.es.md) · [Todos los ejemplos](../../README.es.md) · [12 →](../12_adc_oled/README.es.md)

<img src="docs/portada.png" width="600" alt="UART: recibir">

**Nivel 3** · VHDL · usa UART y display

Lo que escribes en el monitor serie llega a la placa: cada **número** aparece en el display y empuja a los anteriores (teclea `2026` y lo verás). La placa te devuelve cada tecla. Enseña a **recibir** serie: detectar el bit de inicio y leer cada bit por la mitad.

## Qué aprendes

- Detectar el bit de inicio.
- Muestrear cada bit por la mitad.

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench**.
2. Pulsa **Build and Program** (carga en SRAM).
3. Conecta un módulo USB-serie de **3,3 V** al header: TXD del módulo al **pin 50**, RXD al **pin 51** y GND con GND.
4. Abre un monitor serie a **115200** en el puerto del módulo (en Linux: `screen /dev/ttyACM0 115200`; se sale con Ctrl+A, K, y).
5. Escribe números.

En la V1.0 hace falta el módulo: el programador de la placa lleva los datos de la FPGA a la PC, pero no de la PC a la FPGA.

En la V1.0, LD5 y LD6 comparten línea con la UART: es normal verlos encendidos o parpadear.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `receptor.vhd`: recibe un byte.
- `transmisor.vhd`: devuelve el byte a la PC.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`: los del contador.
- `placa.vhd`: la frecuencia del reloj de la placa.
- `uart_rx.vhd`: guarda los números y une los bloques.

## Prueba tú

Haz que la tecla `c` ponga el display en cero.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `rx` | PC → UART | 50 | 3.3 V |
| `tx` | UART → PC | 51 | 3.3 V |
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

</details>
