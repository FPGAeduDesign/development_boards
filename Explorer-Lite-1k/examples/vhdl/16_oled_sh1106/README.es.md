# 16 · OLED de 1,3"

[English](README.md) · [← 15](../15_teclado/README.es.md) · [Todos los ejemplos](../../README.es.md) · [17 →](../17_distancia/README.es.md)

<img src="docs/portada.png" width="600" alt="OLED de 1,3"">

**Nivel 3** · VHDL · usa I2C y una OLED de 1,3" (128×64, SH1106)

## Qué verás en tu placa

Dos títulos, un contador de segundos y una barra que crece con él.

<img src="docs/foto.jpg" width="600" alt="La OLED conectada a la Explorer Lite-1k">

## Cómo conectarla

Directa en el conector I2C, en la fila **`GND 3V3 SCL SDA`**, que coincide con las patas `GND VCC SCL SDA` del módulo.

> [!WARNING]
> Conéctala con la placa apagada y comprueba el orden de **VCC y GND** de tu módulo: no todos son iguales.

## Girar la imagen

Según cómo quede montada, la imagen puede salir de cabeza. Se corrige con una línea de [`src/placa.vhd`](src/placa.vhd):

```vhdl
constant OLED_GIRADA : boolean := true;    -- gira la imagen 180°
```

El giro lo hace el propio controlador: cambian dos comandos al prepararlo (`A1`→`A0` para las columnas y `C8`→`C0` para las filas), sin gastar más lógica de la FPGA.

| `OLED_GIRADA = false` | `OLED_GIRADA = true` |
|---|---|
| <img src="docs/foto_sin_girar.jpg" width="400" alt="Imagen de cabeza"> | <img src="docs/foto.jpg" width="400" alt="Imagen derecha"> |

## En qué se diferencia de la de 0,91"

La de [13](../13_oled/README.es.md) usa un SSD1306. El SH1106 no avanza solo de una franja a la siguiente: antes de cada una hay que indicarla (`B0` a `B7`), y su memoria es de 132 columnas, así que la imagen empieza en la columna 2.

## Qué aprendes

- Adaptar un diseño a otro controlador de pantalla.
- Escribir una OLED franja por franja.
- Configurar el hardware con una constante.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 o posterior.
2. Conecta el USB-C marcado **JTAG**.
3. Pulsa **Build and Program** (carga en SRAM).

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
