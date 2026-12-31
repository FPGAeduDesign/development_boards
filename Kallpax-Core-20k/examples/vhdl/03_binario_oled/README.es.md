# 03 · Binario en la OLED

[English](README.md) · [← 02](../02_compuertas/README.es.md) · [Todos los ejemplos](../../README.es.md) · [04 →](../04_parpadeo/README.es.md)

<img src="docs/portada.png" width="600" alt="Binario en la OLED">

**Nivel 1** · VHDL · usa los 8 interruptores, la OLED y los LEDs

## Qué verás en tu placa

Los 8 interruptores forman un número. La **OLED** lo muestra en binario, hexadecimal y decimal (0 a 255). **SW8** es el bit de más peso. Los LEDs copian los interruptores.

## Qué aprendes

- Representar un número en tres bases.
- Pasar de binario a decimal sumando 3 y desplazando.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`bin_bcd.vhd`](src/bin_bcd.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`letras.vhd`](src/letras.vhd) · [`oled.vhd`](src/oled.vhd) · [`placa.vhd`](src/placa.vhd) · [`textos.vhd`](src/textos.vhd) · [`binario_oled.vhd`](src/binario_oled.vhd).

## Máquinas de estados

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Muestra el número con signo (complemento a dos).

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `sw[0..7]` | SW1 a SW8 | 7 10 12 23 25 27 29 32 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
