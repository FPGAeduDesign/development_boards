# 14 · Teclado de notas

[English](README.md) · [← 13](../13_adc_oled/README.es.md) · [Todos los ejemplos](../../README.es.md) · [15 →](../15_estrellita/README.es.md)

<img src="docs/portada.png" width="600" alt="Teclado de notas">

**Nivel 3** · VHDL · usa el amplificador MAX98357A, los interruptores y los LEDs

## Qué verás en tu placa

Cada interruptor es una nota: **SW1** Do, hasta **SW8** Do agudo. Si subes varios, suena el de número más bajo. Con todos abajo, el amplificador se apaga.

> [!NOTE]
> Comprobado en simulación. Falta probarlo en la placa con un parlante.

## Qué aprendes

- Generar una frecuencia con un acumulador de fase.
- Enviar audio por I2S.

## Qué necesitas

- Parlante de 4 u 8 Ω en el conector rojo **SPK**.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> Empieza con el volumen que trae (`VOLUMEN` en `tono.vhd`) y súbelo poco a poco.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2s.vhd`](src/i2s.vhd) · [`placa.vhd`](src/placa.vhd) · [`tono.vhd`](src/tono.vhd).

## Prueba tú

Cambia la onda cuadrada por una triangular.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `sw[0..7]` | SW1 a SW8 | 7 10 12 23 25 27 29 32 |
| `bclk` | Amplificador MAX98357A | 46 |
| `lrclk` | Amplificador MAX98357A | 45 |
| `din` | Amplificador MAX98357A | 47 |
| `sd_mode` | Amplificador MAX98357A | 48 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
