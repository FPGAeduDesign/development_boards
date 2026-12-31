# 16 · Piano desde la PC

[English](README.md) · [← 15](../15_estrellita/README.es.md) · [Todos los ejemplos](../../README.es.md) · [17 →](../17_hdmi_barras/README.es.md)

<img src="docs/portada.png" width="600" alt="Piano desde la PC">

**Nivel 3** · VHDL · usa la UART, el amplificador y los LEDs

## Qué verás en tu placa

Las teclas **1** a **8** de la PC tocan las notas de Do a Do. La placa devuelve el sonido por la misma UART y enciende el LED de la nota.

> [!NOTE]
> Comprobado en simulación. Falta probarlo en la placa con un parlante.

## Qué aprendes

- Recibir órdenes y enviar audio a la vez.
- Medir la duración de cada nota.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).
4. En la PC (Linux), ejecuta `python3 pc/teclado.py` y pulsa las teclas 1 a 8. La tecla `q` termina.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2s.vhd`](src/i2s.vhd) · [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`sonido.vhd`](src/sonido.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`uart_teclas.vhd`](src/uart_teclas.vhd).

## Prueba tú

Alarga las notas con `CICLOS_NOTA`.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `rx` | UART, desde la PC | 3 |
| `tx` | UART, hacia la PC | 4 |
| `bclk` | Amplificador MAX98357A | 46 |
| `lrclk` | Amplificador MAX98357A | 45 |
| `din` | Amplificador MAX98357A | 47 |
| `sd_mode` | Amplificador MAX98357A | 48 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
