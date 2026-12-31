# 12 · Texto en la OLED

[English](README.md) · [← 11](../11_uart_rx/README.es.md) · [Todos los ejemplos](../../README.es.md) · [13 →](../13_adc_oled/README.es.md)

<img src="docs/portada.png" width="600" alt="Texto en la OLED">

**Nivel 3** · VHDL · usa la OLED de la placa (SSD1306, 128×64)

## Qué verás en tu placa

La **OLED** muestra `FPGAEDUDESIGN`, `KALLPAX` en letra grande, `CORE-20K` y `CUSCO - PERU`.

## Qué aprendes

- Hablar por I2C con una pantalla.
- Dibujar letras de 5×7 puntos.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

La placa rotula la pantalla como `0x78`: es la dirección `0x3C` con el bit de escritura añadido.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2c.vhd`](src/i2c.vhd) · [`oled_texto.vhd`](src/oled_texto.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`oled.vhd`](src/oled.vhd).

## Máquinas de estados

`oled.vhd` · `bloque`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_bloque-oscuro.png">
  <img src="docs/fsm_oled_bloque.png" alt="Máquina de estados oled.bloque">
</picture>

[SVG](docs/fsm_oled_bloque.svg)

`oled.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_estado-oscuro.png">
  <img src="docs/fsm_oled_estado.png" alt="Máquina de estados oled.estado">
</picture>

[SVG](docs/fsm_oled_estado.svg)

## Prueba tú

Cambia los textos en `pantalla.vhd` (mayúsculas, hasta 16 letras).

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |

Todas las señales son de 3.3 V.

</details>
