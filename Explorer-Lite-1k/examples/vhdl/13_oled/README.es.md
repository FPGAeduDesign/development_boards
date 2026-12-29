# 13 · Texto en OLED

[English](README.md) · [← 12](../12_escaner_i2c/README.es.md) · [Todos los ejemplos](../../README.es.md) · [14 →](../14_lcd_i2c/README.es.md)

<img src="docs/portada.png" width="600" alt="Texto en OLED">

**Nivel 3** · VHDL · usa I2C

## Qué verás en tu placa

Escribe en una OLED SSD1306 (`0x3C`) dos títulos y un contador de segundos.

```
 FPGAEDUDESIGN
EXPLORER LITE-1K
SEGUNDOS    0012
```

Viene preparado para 128×32. Si la tuya es de 128×64, cambia `OLED_FILAS` en `src/placa.vhd`.

## Qué aprendes

- Preparar una OLED por I2C.
- Dibujar letras con una fuente de 5×7 guardada en la FPGA.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 o posterior.
2. Conecta el USB-C marcado **JTAG**.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> Conecta la OLED con la placa apagada, en la fila del conector cuyo orden de **VCC y GND** coincida con el de tu módulo, y a **3.3 V**.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- [`contador.vhd`](src/contador.vhd)
- [`hola_oled.vhd`](src/hola_oled.vhd)
- [`i2c.vhd`](src/i2c.vhd)
- [`oled.vhd`](src/oled.vhd)
- [`pantalla.vhd`](src/pantalla.vhd)
- [`placa.vhd`](src/placa.vhd)

## Máquinas de estados

`oled.vhd` · `bloque`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_bloque-oscuro.png">
  <img src="docs/fsm_oled_bloque.png" alt="oled.bloque">
</picture>

[SVG](docs/fsm_oled_bloque.svg)

`oled.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_estado-oscuro.png">
  <img src="docs/fsm_oled_estado.png" alt="oled.estado">
</picture>

[SVG](docs/fsm_oled_estado.svg)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `scl` | I2C SCL | 28 |
| `sda` | I2C SDA | 27 |

Todas las señales son de 3.3 V.

</details>
