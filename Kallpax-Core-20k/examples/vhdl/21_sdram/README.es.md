# 21 · Prueba de la SDRAM

[English](README.md) · [← 20](../20_ping/README.es.md) · [Todos los ejemplos](../../README.es.md) · [22 →](../22_flash/README.es.md)

<img src="docs/portada.png" width="600" alt="Prueba de la SDRAM">

**Nivel 3** · VHDL · usa la SDRAM interna, la OLED, la UART y los LEDs

## Qué verás en tu placa

Escribe los **8 MB**, espera, los lee y compara, sin parar. La **OLED** muestra la fase, las pasadas y los errores: con la memoria sana dice `TODO BIEN`. **LD1** a **LD7** cuentan las pasadas; **LD8** se enciende si hubo algún error.

## Qué aprendes

- Controlar una SDRAM: filas, columnas y refresco.
- Probar una memoria completa.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).
4. Opcional: por la UART (115200 baudios), la tecla `e` provoca un error, para ver que se detecta.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2c.vhd`](src/i2c.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`probador.vhd`](src/probador.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`sdram_prueba.vhd`](src/sdram_prueba.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`sdram.vhd`](src/sdram.vhd).

## Máquinas de estados

`probador.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_probador_estado-oscuro.png">
  <img src="docs/fsm_probador_estado.png" alt="Máquina de estados probador.estado">
</picture>

[SVG](docs/fsm_probador_estado.svg)

`sdram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sdram_estado-oscuro.png">
  <img src="docs/fsm_sdram_estado.png" alt="Máquina de estados sdram.estado">
</picture>

[SVG](docs/fsm_sdram_estado.svg)

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Mide cuánto tarda una pasada.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `rx` | UART, desde la PC | 3 |
| `tx` | UART, hacia la PC | 4 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
