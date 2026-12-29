# 15 · Teclado 4×4

[English](README.md) · [← 14](../14_lcd_i2c/README.es.md) · [Todos los ejemplos](../../README.es.md) · [16 →](../16_oled_sh1106/README.es.md)

<img src="docs/portada.png" width="600" alt="Teclado 4×4">

**Nivel 3** · VHDL · usa un teclado matricial 4×4, el display y la UART

## Qué verás en tu placa

Cada tecla entra por la derecha del display y empuja a las anteriores; `*` borra y `#` se ve como `H`. La tecla también sale por el puerto serie (115200, USB-C **UART**).

## Cómo conectar el teclado

La cinta va **directa en la fila del LCD**, con la primera pata en el pin **43** y la última en el **34**: filas en 43, 42, 41, 40 y columnas en 39, 38, 35, 34.

> [!WARNING]
> Conéctalo con la placa apagada y comprueba que ninguna pata toque los huecos `V0`, `5V` o `GND` del mismo conector.

## Qué aprendes

- Barrer un teclado matricial: 16 teclas con 8 pines.
- **Lógica positiva:** una fila en alto y columnas con pull-down.
- Antirrebote de todo el teclado.
- Compartir un pin entre dos usos en momentos distintos.

## Dos detalles de esta placa

- Las filas son salidas que siempre manejan alto o bajo. Los pines 43 y 42 (`MODE0` y `MODE1`) se quedan en bajo si se sueltan con `Z`, al menos con las herramientas libres usadas aquí.
- El pin 34 es la columna 4 y el segmento A. Mientras se muestra el display, las filas copian el valor del segmento para que una tecla pulsada no lo atenúe.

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

- [`envio.vhd`](src/envio.vhd)
- [`letra_ascii.vhd`](src/letra_ascii.vhd)
- [`matriz.vhd`](src/matriz.vhd)
- [`pantalla.vhd`](src/pantalla.vhd)
- [`placa.vhd`](src/placa.vhd)
- [`teclado.vhd`](src/teclado.vhd)
- [`transmisor.vhd`](src/transmisor.vhd)

## Prueba tú

Haz que la tecla `A` muestre la suma de los dígitos escritos.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `fila[0]` | Teclado fila 1 | 43 |
| `fila[1]` | Teclado fila 2 | 42 |
| `fila[2]` | Teclado fila 3 | 41 |
| `fila[3]` | Teclado fila 4 | 40 |
| `col[0]` | Teclado columna 1 | 39 |
| `col[1]` | Teclado columna 2 | 38 |
| `col[2]` | Teclado columna 3 | 35 |
| `col4` | Columna 4 y segmento A | 34 |
| `seg[0]` | B | 32 |
| `seg[1]` | C | 30 |
| `seg[2]` | D | 29 |
| `seg[3]` | E | 28 |
| `seg[4]` | F | 33 |
| `seg[5]` | G | 31 |
| `seg[6]` | punto | 27 |
| `dig[0]` | DIG1 | 24 |
| `dig[1]` | DIG2 | 23 |
| `dig[2]` | DIG3 | 22 |
| `dig[3]` | DIG4 | 21 |
| `tx` | UART TX (CH340) | 10 |

Todas las señales son de 3.3 V.

</details>
