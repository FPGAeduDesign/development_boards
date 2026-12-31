# 18 · Tarjeta microSD

[English](README.md) · [← 17](../17_hdmi_barras/README.es.md) · [Todos los ejemplos](../../README.es.md) · [19 →](../19_ethernet/README.es.md)

<img src="docs/portada.png" width="600" alt="Tarjeta microSD">

**Nivel 3** · VHDL · usa la microSD, la OLED, S1 y los LEDs

## Qué verás en tu placa

La placa inicia la tarjeta y lee su **sector 0**. La OLED muestra si la leyó, su tipo y tres datos: la partición, dónde empieza y la firma, que debe ser `55AA`. **LD1**: leída; **LD8**: error. **S1** vuelve a leer. **Solo lee**: no cambia nada en la tarjeta.

> [!NOTE]
> Comprobado en simulación. Falta probarlo en la placa con una tarjeta.

## Qué aprendes

- Iniciar una tarjeta en modo SPI.
- Leer un bloque de 512 bytes.

## Qué necesitas

- Una tarjeta microSD, formateada en la PC.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

> [!WARNING]
> **S3** comparte pin con la tarjeta. No lo pulses con la tarjeta puesta.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2c.vhd`](src/i2c.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`sd.vhd`](src/sd.vhd) · [`spi.vhd`](src/spi.vhd) · [`microsd.vhd`](src/microsd.vhd).

## Máquinas de estados

`sd.vhd` · `fase`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sd_fase-oscuro.png">
  <img src="docs/fsm_sd_fase.png" alt="Máquina de estados sd.fase">
</picture>

[SVG](docs/fsm_sd_fase.svg)

`sd.vhd` · `paso`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sd_paso-oscuro.png">
  <img src="docs/fsm_sd_paso.png" alt="Máquina de estados sd.paso">
</picture>

[SVG](docs/fsm_sd_paso.svg)

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Lee el sector donde empieza la partición.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `s1` | S1 | 34 |
| `sd_cs` | microSD | 41 |
| `sd_mosi` | microSD | 40 |
| `sd_clk` | microSD | 39 |
| `sd_miso` | microSD | 38 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
