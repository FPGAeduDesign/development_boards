# 12 · ADC en OLED

[English](README.md) · [← 11](../11_uart_rx/README.es.md) · [Todos los ejemplos](../../README.es.md) · [13 →](../13_flash_spi/README.es.md)

<img src="docs/portada.png" width="600" alt="ADC en OLED">

**Nivel 3** · VHDL · usa ADC, OLED y display

Mide el voltaje de la entrada **A0** diez veces por segundo y lo muestra en una pantalla OLED, con una barra, y en el display (`1.650`). Enseña **I2C**: dos cables para hablar con varios circuitos.

## Qué aprendes

- El protocolo I2C.
- Convertir un número binario a dígitos decimales.

## Qué necesitas

- Una pantalla OLED **SSD1306 I2C** en el header I2C (GND, VCC a 3V3, SCL, SDA). Viene ajustado para la de **128×32** (0,91"); para la de **128×64** (0,96") cambia `OLED_FILAS` a `64` en `src/placa.vhd`.
- Algo que medir en **A0**: un potenciómetro entre 3V3 y GND, o un cable a 3V3 o GND. **No pases de 3,3 V.**

## Cómo usarlo

1. Conecta la OLED y la entrada A0 con la placa apagada.
2. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `i2c.vhd`: maestro I2C, usado dos veces.
- `ads1115.vhd`: pide la medida al ADC.
- `bin_bcd.vhd`: milivoltios a dígitos.
- `oled.vhd` y `pantalla.vhd`: envían y dibujan la imagen.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`: los del contador.
- `adc_oled.vhd`: une los bloques.

Algunos módulos OLED no responden si las líneas solo se sueltan hacia las resistencias de la placa. Por eso `i2c.vhd` tiene la opción `FUERTE`, que la OLED usa: también fuerza el nivel alto y suelta SDA únicamente cuando contesta la pantalla. El ADC sigue en drenador abierto.

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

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

Cambia `x"C2"` por `x"D2"` en `ads1115.vhd` para medir **A1**.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `adc_scl` | ADS1115 | 57 | 3.3 V |
| `adc_sda` | ADS1115 | 56 | 3.3 V |
| `oled_scl` | Header I2C SCL | 55 | 3.3 V |
| `oled_sda` | Header I2C SDA | 54 | 3.3 V |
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
