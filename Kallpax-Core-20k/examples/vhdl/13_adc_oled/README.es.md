# 13 · Voltímetro de 8 canales

[English](README.md) · [← 12](../12_oled/README.es.md) · [Todos los ejemplos](../../README.es.md) · [14 →](../14_tono/README.es.md)

<img src="docs/portada.png" width="600" alt="Voltímetro de 8 canales">

**Nivel 3** · VHDL · usa el ADC MCP3208, la OLED y los interruptores

## Qué verás en tu placa

La **OLED** muestra el voltaje de las entradas **A0** a **A7**, una por línea, con su barra. Cada interruptor muestra u oculta un canal: **SW1** es A0 y **SW8** es A7. Se mide 10 veces por segundo.

## Qué aprendes

- Leer un conversor analógico-digital por SPI.
- Convertir el código de 12 bits en milivoltios.

## Qué necesitas

- Un potenciómetro o un cable, en el header de entradas analógicas. Une su GND con el de la placa.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> Las entradas aceptan **de 0 a 3,3 V**. No conectes 5 V. Una entrada sin conectar marca valores al azar.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`bin_bcd.vhd`](src/bin_bcd.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`mcp3208.vhd`](src/mcp3208.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`adc_oled.vhd`](src/adc_oled.vhd).

## Máquinas de estados

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Muestra el valor más alto medido en A0.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `sw[0..7]` | SW1 a SW8 | 7 10 12 23 25 27 29 32 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |
| `adc_sclk` | ADC MCP3208 | 67 |
| `adc_mosi` | ADC MCP3208 | 65 |
| `adc_miso` | ADC MCP3208 | 66 |
| `adc_cs` | ADC MCP3208 | 64 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |

Todas las señales son de 3.3 V.

</details>
