# 15 · Estrellita

[English](README.md) · [← 14](../14_tono/README.es.md) · [Todos los ejemplos](../../README.es.md) · [16 →](../16_uart_teclas/README.es.md)

<img src="docs/portada.png" width="600" alt="Estrellita">

**Nivel 3** · VHDL · usa el amplificador, la UART y los LEDs

## Qué verás en tu placa

Suena «Estrellita» y se repite. Cada LED es la nota que suena: **LD1** Do, **LD2** Re, y así. Sin parlante también puedes oírla: la placa envía el sonido a la PC por la UART.

> [!NOTE]
> Probado con el sonido que llega a la PC. Falta probarlo con un parlante en la placa.

## Qué aprendes

- Guardar una canción en una tabla.
- Repartir el mismo sonido a dos salidas.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).
4. Para oírla en la PC (Linux), ejecuta `python3 pc/escuchar.py`. Si no encuentra la placa, dale el puerto: `python3 pc/escuchar.py /dev/ttyUSB1`.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2s.vhd`](src/i2s.vhd) · [`melodia.vhd`](src/melodia.vhd) · [`placa.vhd`](src/placa.vhd) · [`sonido.vhd`](src/sonido.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`estrellita.vhd`](src/estrellita.vhd).

## Prueba tú

Escribe otra canción en `melodia.vhd`.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `tx` | UART, hacia la PC | 4 |
| `bclk` | Amplificador MAX98357A | 46 |
| `lrclk` | Amplificador MAX98357A | 45 |
| `din` | Amplificador MAX98357A | 47 |
| `sd_mode` | Amplificador MAX98357A | 48 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
