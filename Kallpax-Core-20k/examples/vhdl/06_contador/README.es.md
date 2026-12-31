# 06 · Contador en la OLED

[English](README.md) · [← 05](../05_barrido/README.es.md) · [Todos los ejemplos](../../README.es.md) · [07 →](../07_pulsadores/README.es.md)

<img src="docs/portada.png" width="600" alt="Contador en la OLED">

**Nivel 2** · VHDL · usa la OLED, los LEDs, SW1 y S3

## Qué verás en tu placa

Cuenta de **0000 a 9999**, diez veces por segundo. **SW1** elige: abajo sube, arriba baja. **S3** la pone en cero. Los LEDs muestran las dos últimas cifras en BCD.

## Qué aprendes

- Encadenar cuatro dígitos decimales con acarreo.
- Repetir un bloque con `for … generate`.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> **S3** comparte pin con la microSD. Saca la tarjeta antes de usarlo.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`bcd.vhd`](src/bcd.vhd) · [`divisor.vhd`](src/divisor.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`letras.vhd`](src/letras.vhd) · [`oled.vhd`](src/oled.vhd) · [`placa.vhd`](src/placa.vhd) · [`textos.vhd`](src/textos.vhd) · [`contador.vhd`](src/contador.vhd).

## Máquinas de estados

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Agrega un quinto dígito.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `rst` | S3 | 38 |
| `sw` | SW1 | 7 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
