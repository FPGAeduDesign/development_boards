# 29 · Vúmetro con tu música

[English](README.md) · [← 28](../28_bsram_vs_sdram/README.es.md) · [Todos los ejemplos](../../README.es.md)

<img src="docs/portada.png" width="600" alt="Vúmetro con tu música">

**Nivel 3** · VHDL · usa el conversor PCM1808, el amplificador, los interruptores, los LEDs y la UART

## Qué verás en tu placa

Conecta la música de tu laptop a la placa: la barra de LEDs, **LD1** a **LD8**, sube y baja con el volumen. Con **SW1** arriba, la música suena por el parlante.

| SW3 | SW2 | Volumen del parlante |
|---|---|---|
| abajo | abajo | × 1 |
| abajo | arriba | × 2 |
| arriba | abajo | × 4 |
| arriba | arriba | × 8 |

## Qué aprendes

- Recibir audio por I2S y generar sus relojes.
- Medir el nivel de una señal.
- Subir el volumen sin pasarse del límite.

## Qué necesitas

- Cable auxiliar de 3,5 mm, de la salida de audífonos de la laptop al jack de la placa.
- Parlante suelto de 4 a 16 Ω en el conector rojo **SPK** (opcional).

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).
4. Pon música con el volumen de la laptop a la mitad y sube **SW1**.
5. Sin parlante, óyela en otra PC (Linux) con `python3 pc/escuchar.py`. Si no encuentra la placa, dale el puerto: `python3 pc/escuchar.py /dev/ttyUSB1`.

> [!WARNING]
> En **SPK** conecta solo un parlante suelto: ni audífonos ni un parlante con amplificador propio, porque ninguno de sus dos cables es tierra.

El PCM1808 debe estar en modo esclavo y formato I2S (jumpers **J2**, **J3** y **J4**). En modo maestro, él y la FPGA manejarían los mismos cables.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`entrada_i2s.vhd`](src/entrada_i2s.vhd) · [`nivel.vhd`](src/nivel.vhd) · [`placa.vhd`](src/placa.vhd) · [`promedio.vhd`](src/promedio.vhd) · [`salida_i2s.vhd`](src/salida_i2s.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`volumen.vhd`](src/volumen.vhd) · [`vumetro.vhd`](src/vumetro.vhd).

## Prueba tú

Haz que los LEDs muestren solo el canal izquierdo.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `scki` | Conversor PCM1808 | 51 |
| `bck` | Conversor PCM1808 | 50 |
| `lrck` | Conversor PCM1808 | 52 |
| `dout` | Conversor PCM1808 | 49 |
| `sw[0..2]` | SW1 a SW3 | 7 10 12 |
| `bclk` | Amplificador MAX98357A | 46 |
| `lrclk` | Amplificador MAX98357A | 45 |
| `din` | Amplificador MAX98357A | 47 |
| `sd_mode` | Amplificador MAX98357A | 48 |
| `tx` | UART, hacia la PC | 4 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
