# 12 · Escáner I2C

[English](README.md) · [← 11](../11_uart_rx/README.es.md) · [Todos los ejemplos](../../README.es.md) · [13 →](../13_oled/README.es.md)

<img src="docs/portada.png" width="600" alt="Escáner I2C">

**Nivel 3** · VHDL · usa I2C y UART

## Qué verás en tu placa

Pregunta en cada dirección, de `0x08` a `0x77`, quién está conectado y lo cuenta por el puerto serie (115200) cada dos segundos:

```
Bus I2C (SCL 28, SDA 27)
  0x3C  OLED SSD1306
```

Es lo primero que conviene probar cuando una pantalla o un sensor no responde. El nombre se deduce de la dirección.

## Qué aprendes

- Cómo responde un dispositivo I2C (ACK).
- Recorrer direcciones y mostrar un informe.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 o posterior.
2. Conecta el USB-C marcado **JTAG**.
3. Pulsa **Build and Program** (carga en SRAM).

> [!IMPORTANT]
> Un HW-61 (LCD) enchufado directo queda con SDA y SCL cruzados: para escanearlo, pon `scl` = 27 y `sda` = 28 en `pins.cst`.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- [`divisor.vhd`](src/divisor.vhd)
- [`escaner.vhd`](src/escaner.vhd)
- [`i2c.vhd`](src/i2c.vhd)
- [`informe.vhd`](src/informe.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)

## Máquinas de estados

`escaner.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_escaner_estado-oscuro.png">
  <img src="docs/fsm_escaner_estado.png" alt="escaner.estado">
</picture>

[SVG](docs/fsm_escaner_estado.svg)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `scl` | I2C SCL | 28 |
| `sda` | I2C SDA | 27 |
| `tx` | UART TX (CH340) | 10 |

Todas las señales son de 3.3 V.

</details>
