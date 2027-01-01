# 22 · Escáner I2C

[English](README.md) · [← 20](../20_camara_720p/README.es.md) · [Todos los ejemplos](../../README.es.md) · [23 →](../23_ov7670_color/README.es.md)

<img src="docs/portada.png" width="600" alt="Escáner I2C">

**Nivel 3** · VHDL · usa los dos buses I2C, display y UART

Pregunta en cada dirección, de `0x08` a `0x77`, quién está conectado en los **dos buses I2C** de la placa, y lo cuenta por el puerto serie y en el display. Es lo primero que conviene probar cuando un sensor o una pantalla no responde.

```
Header OLED (SCL 55, SDA 54)
  0x3C  OLED SSD1306
Bus del ADC (SCL 57, SDA 56)
  0x48  ADC ADS1115
```

En el display, `1. 3C` es la dirección `0x3C` en el header OLED y `2. 48` la `0x48` en el bus del ADC. `----` significa que no hay nada (o que es la primera búsqueda).

El nombre se deduce de la dirección: indica lo más probable, no lee la identidad del chip.

## Qué aprendes

- Cómo responde un dispositivo I2C (ACK).
- Recorrer direcciones y mostrar un informe.

## Cómo funciona

Para cada dirección: **inicio**, se envía la dirección y **parada**. Si alguien baja SDA en el noveno pulso (ACK), está ahí. Antes de cada búsqueda se dan 9 pulsos y una parada para soltar un dispositivo que hubiera quedado a medias.

## Cómo usarlo

1. Conecta los módulos con la placa apagada (header I2C: GND, 3V3, SCL, SDA).
2. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.
3. Abre un monitor serie a **115200** en el puerto de la placa, o conecta un módulo USB-serie de 3,3 V: su RXD al **pin 51** y GND con GND.

El header OLED se maneja con el nivel alto forzado, porque algunas pantallas no responden solo con las resistencias de la placa. No conectes ahí dos dispositivos que estiren el reloj (*clock stretching*).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `i2c.vhd`: maestro I2C (el del ejemplo 12, con la salida `nack`).
- `escaner.vhd`: recorre las direcciones de los dos buses.
- `informe.vhd` y `transmisor.vhd`: escriben el texto por el puerto serie.
- `resultados.vhd` y `display.vhd`: guardan hasta 8 hallazgos y los muestran.
- `divisor.vhd`, `placa.vhd`: los de siempre.

## Máquinas de estados

Exportada con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado.

`escaner.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_escaner_estado-oscuro.png">
  <img src="docs/fsm_escaner_estado.png" alt="Máquina de estados escaner.estado">
</picture>

[SVG](docs/fsm_escaner_estado.svg)

## Prueba tú

Agrega el nombre de tu sensor en la función `nombre` de `informe.vhd`.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `oled_scl` | Header I2C SCL | 55 | 3.3 V |
| `oled_sda` | Header I2C SDA | 54 | 3.3 V |
| `adc_scl` | ADS1115 | 57 | 3.3 V |
| `adc_sda` | ADS1115 | 56 | 3.3 V |
| `tx` | UART → PC | 51 | 3.3 V |
| `seg[0..7]` | A–G y punto | 84, 82, 80, 77, 76, 83, 81, 79 | 1.8 / 3.3 V |
| `dig[0..3]` | DIG1–DIG4 | 85, 86, 3, 4 | 1.8 V |

</details>
